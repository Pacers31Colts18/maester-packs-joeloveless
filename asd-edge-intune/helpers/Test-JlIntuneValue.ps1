# Copied from shared/helpers/Test-JlIntuneValue.ps1 by tools/Sync-Helpers.ps1. Do not edit here.
function Test-JlIntuneValue {
    <#
    .SYNOPSIS
        Compares the configured value(s) with the expected value using one operator. Comparisons are on strings,
        case-insensitive, except gt/ge/lt/le, which are numeric.
    #>
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [AllowNull()] [AllowEmptyCollection()] [object[]] $Actual,
        [Parameter(Mandatory)] [ValidateSet('eq', 'ne', 'gt', 'ge', 'lt', 'le', 'in', 'notIn', 'contains', 'match', 'exists')] [string] $Operator,
        [AllowNull()] [object] $Expected
    )

    $Actual = @($Actual | Where-Object { $null -ne $_ })
    $expectedText = @(@($Expected) | ForEach-Object { "$_" })
    $culture = [System.Globalization.CultureInfo]::InvariantCulture

    # User rights hold accounts as names (BUILTIN\Administrators) or as SIDs (*S-1-5-32-544), and a policy built from
    # a Microsoft baseline uses SIDs. For the equality-style operators a well-known account compares as its SID, so
    # either form on either side matches. Anything else compares as the text it is, as before.
    switch ($Operator) {
        'exists' { return $Actual.Count -gt 0 }
        'eq' { return $Actual.Count -eq 1 -and (ConvertTo-JlIntuneAccountKey -Text $Actual[0]) -eq (ConvertTo-JlIntuneAccountKey -Text "$Expected") }
        'ne' {
            $unwanted = ConvertTo-JlIntuneAccountKey -Text "$Expected"
            return $Actual.Count -gt 0 -and @($Actual | Where-Object { (ConvertTo-JlIntuneAccountKey -Text $_) -eq $unwanted }).Count -eq 0
        }
        'match' { return $Actual.Count -gt 0 -and @($Actual | Where-Object { "$_" -notmatch "$Expected" }).Count -eq 0 }
        'in' {
            $wanted = @($expectedText | ForEach-Object { ConvertTo-JlIntuneAccountKey -Text $_ })
            return $Actual.Count -gt 0 -and @($Actual | Where-Object { (ConvertTo-JlIntuneAccountKey -Text $_) -notin $wanted }).Count -eq 0
        }
        'notIn' {
            $wanted = @($expectedText | ForEach-Object { ConvertTo-JlIntuneAccountKey -Text $_ })
            return $Actual.Count -gt 0 -and @($Actual | Where-Object { (ConvertTo-JlIntuneAccountKey -Text $_) -in $wanted }).Count -eq 0
        }
        'contains' {
            $have = @($Actual | ForEach-Object { ConvertTo-JlIntuneAccountKey -Text $_ })
            return $Actual.Count -gt 0 -and @($expectedText | Where-Object { (ConvertTo-JlIntuneAccountKey -Text $_) -notin $have }).Count -eq 0
        }
    }
    # gt / ge / lt / le
    if ($Actual.Count -ne 1) { return $false }
    $number = 0.0
    $target = 0.0
    if (-not [double]::TryParse("$($Actual[0])", [System.Globalization.NumberStyles]::Float, $culture, [ref]$number)) { return $false }
    if (-not [double]::TryParse("$Expected", [System.Globalization.NumberStyles]::Float, $culture, [ref]$target)) { throw "Operator '$Operator' needs a numeric expected value, not '$Expected'." }
    switch ($Operator) {
        'gt' { $number -gt $target }
        'ge' { $number -ge $target }
        'lt' { $number -lt $target }
        'le' { $number -le $target }
    }
}
