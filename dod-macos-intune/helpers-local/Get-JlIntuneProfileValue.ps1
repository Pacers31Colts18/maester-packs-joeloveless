function Get-JlIntuneProfileValue {
    <#
    .SYNOPSIS
        Found / Values for one key of one payload type in a profile read by ConvertFrom-JlPlist.
    .PARAMETER PayloadType
        The payload type or preference domain. A domain delivered inside com.apple.ManagedClient.preferences counts
        the same as a payload of that type.
    .PARAMETER Key
        The path to the value: one name, or several for a value inside a dictionary or a list. Lists on the way are
        walked item by item. Names are taken whole, dots and spaces included.
    #>
    [CmdletBinding()]
    [OutputType([hashtable])]
    param(
        [Parameter(Mandatory)] [System.Collections.IDictionary] $Root,
        [Parameter(Mandatory)] [string] $PayloadType,
        [Parameter(Mandatory)] [string[]] $Key
    )

    $sources = @(foreach ($payload in @($Root['PayloadContent'])) {
            if ($payload -isnot [System.Collections.IDictionary]) { continue }
            if ($payload['PayloadType'] -ceq $PayloadType) { $payload; continue }
            if ($payload['PayloadType'] -cne 'com.apple.ManagedClient.preferences') { continue }
            $domain = $payload['PayloadContent']
            if ($domain -isnot [System.Collections.IDictionary] -or $domain[$PayloadType] -isnot [System.Collections.IDictionary]) { continue }
            foreach ($forced in @($domain[$PayloadType]['Forced'])) {
                if ($forced -is [System.Collections.IDictionary]) { $forced['mcx_preference_settings'] }
            }
        })

    $found = $false
    $values = [System.Collections.Generic.List[object]]::new()
    $seen = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
    foreach ($source in $sources) {
        $current = @($source)
        $matched = $false
        foreach ($name in $Key) {
            $matched = $false
            $current = @(foreach ($node in $current) {
                    if ($node -isnot [System.Collections.IDictionary] -or -not $node.Contains($name)) { continue }
                    $matched = $true
                    # A list is returned item by item.
                    foreach ($item in @($node[$name])) { $item }
                })
        }
        if (-not $matched) { continue }
        $found = $true
        # Two payloads that say the same thing count as saying it once.
        if ($seen.Add((@($current | ForEach-Object { "$_" }) -join "`n"))) { foreach ($item in $current) { $values.Add($item) } }
    }
    @{ Found = $found; Values = $values.ToArray() }
}
