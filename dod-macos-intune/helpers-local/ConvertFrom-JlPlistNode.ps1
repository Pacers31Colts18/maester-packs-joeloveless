function ConvertFrom-JlPlistNode {
    <#
    .SYNOPSIS
        One property list element as a value: dict as an ordered dictionary with case-sensitive keys, array as an
        array, true/false as a boolean, everything else as its text.
    #>
    [CmdletBinding()]
    param([Parameter(Mandatory)] [System.Xml.XmlElement] $Node)

    $children = @($Node.ChildNodes | Where-Object { $_.NodeType -eq 'Element' })
    switch ($Node.Name) {
        'dict' {
            $result = [System.Collections.Specialized.OrderedDictionary]::new([System.StringComparer]::Ordinal)
            $key = $null
            foreach ($child in $children) {
                if ($child.Name -eq 'key') { $key = $child.InnerText; continue }
                if ($null -eq $key) { throw 'A dict value has no key.' }
                $result[$key] = ConvertFrom-JlPlistNode -Node $child
                $key = $null
            }
            return $result
        }
        'array' {
            $items = [System.Collections.Generic.List[object]]::new()
            foreach ($child in $children) { $items.Add((ConvertFrom-JlPlistNode -Node $child)) }
            return , $items.ToArray()
        }
        'true' { return $true }
        'false' { return $false }
        default { return $Node.InnerText }
    }
}
