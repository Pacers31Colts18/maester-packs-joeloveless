function Test-JLEnableSmartScreenInShell {
    [MaesterTest(
        Id           = 'MP.JL.NCSCW11INT.233',
        Title        = 'Enable Smart Screen In Shell is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Smart Screen',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'ncsc-win11int:ApplicationControl.4',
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
