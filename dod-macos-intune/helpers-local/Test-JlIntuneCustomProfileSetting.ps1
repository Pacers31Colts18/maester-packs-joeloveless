function Test-JlIntuneCustomProfileSetting {
    <#
    .SYNOPSIS
        The body of a custom profile test: reads inside macOS custom configuration profiles. Passes when every setting
        is set as expected by at least one counted profile and, unless -AllowConflicts, no counted profile sets it
        otherwise. By default only assigned profiles count. Writes the result table with Add-MtTestResultDetail and
        returns $true or $false; skips on access denied.
    .PARAMETER PayloadType
        Per setting: the payload type or preference domain, such as com.apple.applicationaccess.
    .PARAMETER Key
        Per setting, same position: the key, with / between the names of a value inside a dictionary or a list.
    .PARAMETER Operator
        Per setting, same position: how the configured value is compared with Expected.
    .PARAMETER Expected
        Per setting, same position: the required value. For in, notIn and contains, the values separated by '|'; for
        exists, empty. A value of false is a real setting, not "not configured".
    #>
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory)] [string[]] $PayloadType,
        [Parameter(Mandatory)] [string[]] $Key,
        [Parameter(Mandatory)] [ValidateSet('eq', 'ne', 'gt', 'ge', 'lt', 'le', 'in', 'notIn', 'contains', 'match', 'exists')] [string[]] $Operator,
        [Parameter(Mandatory)] [AllowEmptyString()] [string[]] $Expected,
        [string] $PolicyNameFilter,
        [bool] $IncludeUnassigned = $false,
        [bool] $AllowConflicts = $false
    )

    $count = $PayloadType.Count
    if ($Key.Count -ne $count -or $Operator.Count -ne $count -or $Expected.Count -ne $count) {
        throw "PayloadType ($count), Key ($($Key.Count)), Operator ($($Operator.Count)) and Expected ($($Expected.Count)) take one item per setting, in the same order."
    }
    $nameFilter = Resolve-JlIntunePolicyNameFilter -PolicyNameFilter $PolicyNameFilter
    $scope = if ($IncludeUnassigned) { '' } else { 'assigned ' }
    $checks = @(for ($i = 0; $i -lt $count; $i++) {
            $wanted = if ($Operator[$i] -in 'in', 'notIn', 'contains') { @($Expected[$i] -split '\|') } else { $Expected[$i] }
            [pscustomobject]@{ Label = "$($PayloadType[$i]) $($Key[$i])"; PayloadType = $PayloadType[$i]; Path = @($Key[$i] -split '/'); Operator = $Operator[$i]; Expected = $wanted; Rows = [System.Collections.Generic.List[object]]::new(); Passing = 0; Conflicts = 0; Pass = $false }
        })

    $unreadable = [System.Collections.Generic.List[string]]::new()
    try {
        foreach ($policy in @(Get-JlIntunePolicy -Source deviceConfiguration -NameFilter $nameFilter -ODataType '#microsoft.graph.macOSCustomConfiguration')) {
            $name = Get-JlIntunePolicyName -Policy $policy
            $payload = [string]$policy.payload
            if (-not $payload) {
                $payload = [string](Invoke-MtGraphRequest -RelativeUri "$(Get-JlIntunePolicyUri -Source deviceConfiguration)('$($policy.id)')" -ApiVersion beta).payload
            }
            $root = ConvertFrom-JlPlist -Payload $payload
            if ($null -eq $root) { $unreadable.Add($name); continue }
            $assignment = $null
            foreach ($check in $checks) {
                $configured = Get-JlIntuneProfileValue -Root $root -PayloadType $check.PayloadType -Key $check.Path
                if (-not $configured.Found) { continue }
                if (-not $assignment) { $assignment = Get-JlIntuneAssignment -Policy $policy -Source deviceConfiguration }
                $check.Rows.Add([pscustomobject]@{
                        Name     = $name
                        Value    = Format-JlIntuneValue -Values $configured.Values
                        Assigned = $assignment.IsAssigned
                        Targets  = $assignment.Targets
                        Meets    = Test-JlIntuneValue -Actual $configured.Values -Operator $check.Operator -Expected $check.Expected
                    })
            }
        }
    } catch {
        if (Test-JlIntuneAccessDenied -ErrorRecord $_) {
            Add-MtTestResultDetail -SkippedBecause NotAuthorized
            return $null
        }
        throw
    }

    foreach ($check in $checks) {
        $counted = @($check.Rows | Where-Object { $IncludeUnassigned -or $_.Assigned })
        $check.Passing = @($counted | Where-Object { $_.Meets }).Count
        $check.Conflicts = @($counted | Where-Object { -not $_.Meets }).Count
        $check.Pass = $check.Passing -gt 0 -and ($AllowConflicts -or $check.Conflicts -eq 0)
    }
    $failed = @($checks | Where-Object { -not $_.Pass })
    $result = $failed.Count -eq 0

    $md = [System.Text.StringBuilder]::new()
    $null = $md.Append("**Checks:** $(@($checks | ForEach-Object { "``$($_.Label)`` $(Format-JlIntuneExpected -Operator $_.Operator -Expected $_.Expected)" }) -join ', ')")
    if ($nameFilter) { $null = $md.Append(" in profiles named ``$nameFilter``") }
    $null = $md.AppendLine().AppendLine()
    $null = $md.AppendLine("**Counts:** $(if ($IncludeUnassigned) { 'every profile' } else { 'assigned profiles only' }); a conflicting value $(if ($AllowConflicts) { 'is allowed' } else { 'fails the test' }).").AppendLine()
    $null = $md.AppendLine('| Setting | Profile | Configured value | Assigned to | Meets the requirement |').AppendLine('| --- | --- | --- | --- | --- |')
    foreach ($check in $checks) {
        $setting = ConvertTo-JlIntuneCell -Text $check.Label
        if ($check.Rows.Count -eq 0) { $null = $md.AppendLine("| $setting | (none in scope) | (not set) | | No |") }
        foreach ($row in $check.Rows) {
            $meets = if ($row.Meets) { 'Yes' } else { 'No' }
            if (-not $IncludeUnassigned -and -not $row.Assigned) { $meets += ' (not counted: unassigned)' }
            $null = $md.AppendLine("| $setting | $(ConvertTo-JlIntuneCell -Text $row.Name) | $($row.Value) | $(ConvertTo-JlIntuneCell -Text $row.Targets) | $meets |")
        }
    }
    $null = $md.AppendLine()
    if ($unreadable.Count) {
        $names = @($unreadable | ForEach-Object { ConvertTo-JlIntuneCell -Text $_ }) -join ', '
        $null = $md.AppendLine("**Not read:** $names (signed, binary or damaged payload; not counted).").AppendLine()
    }
    if ($result) { $null = $md.Append('**Result:** Well done. Every setting is configured as required.') }
    else {
        $why = @($failed | ForEach-Object {
                if ($_.Passing -eq 0) { "$(ConvertTo-JlIntuneCell -Text $_.Label): no ${scope}profile configures it as required" }
                else { "$(ConvertTo-JlIntuneCell -Text $_.Label): $($_.Conflicts) ${scope}profile(s) set a conflicting value" }
            })
        $null = $md.Append("**Result:** $($why.Count) of $($checks.Count) settings are not configured as required. $($why -join '; ').")
    }
    Add-MtTestResultDetail -Result $md.ToString()
    $result
}
