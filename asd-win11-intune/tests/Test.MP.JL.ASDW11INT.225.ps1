function Test-JLTurnOnPowerShellTranscription {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.225',
        Title        = 'Turn on PowerShell Transcription is set to Enabled: Transcript output directory <organisation defined>',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Windows PowerShell',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:PowerShell.3',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD sets Turn on PowerShell Transcription to Enabled with a transcript output directory your organisation chooses. The pack cannot know where you keep transcripts; review it in your policy'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
