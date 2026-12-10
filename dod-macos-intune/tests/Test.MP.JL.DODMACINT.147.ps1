function Test-JLAuthenticatedRoot {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.147',
        Title        = 'Authenticated Root is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'System protection',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-005070',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'A device security state set in Recovery mode, not by a configuration profile; check it on the device.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
