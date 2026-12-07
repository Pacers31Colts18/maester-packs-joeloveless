function Test-JLPreventOverrideForFilesInShell {
    [MaesterTest(
        Id           = 'MP.JL.NCSCW11INT.234',
        Title        = 'Prevent Override For Files In Shell is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Smart Screen',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'ncsc-win11int:ApplicationControl.5',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Organization specific: decide whether your organization requires this setting'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
