function ConvertFrom-JlPlist {
    <#
    .SYNOPSIS
        The root dictionary of a custom configuration profile's payload (base64 of an XML property list), or $null
        when it can't be read: signed, binary, empty or damaged.
    #>
    [CmdletBinding()]
    [OutputType([System.Collections.Specialized.OrderedDictionary])]
    param([AllowNull()] [AllowEmptyString()] [string] $Payload)

    if (-not $Payload) { return $null }
    $reader = $null
    try {
        $stream = [System.IO.MemoryStream]::new([System.Convert]::FromBase64String($Payload))
        # The DOCTYPE names Apple's DTD: it is ignored, and nothing outside the file is ever read.
        $settings = [System.Xml.XmlReaderSettings]::new()
        $settings.DtdProcessing = [System.Xml.DtdProcessing]::Ignore
        $settings.XmlResolver = $null
        $reader = [System.Xml.XmlReader]::Create($stream, $settings)
        $document = [System.Xml.XmlDocument]::new()
        $document.XmlResolver = $null
        $document.Load($reader)
        if ($document.DocumentElement.Name -ne 'plist') { return $null }
        $root = @($document.DocumentElement.ChildNodes | Where-Object { $_.NodeType -eq 'Element' })
        if ($root.Count -ne 1 -or $root[0].Name -ne 'dict') { return $null }
        ConvertFrom-JlPlistNode -Node $root[0]
    } catch {
        # An unreadable profile is reported by the test, not an error of the run.
        Write-Verbose "Payload not read: $($_.Exception.Message)"
        return $null
    } finally {
        if ($reader) { $reader.Dispose() }
    }
}
