function Test-JLSecurityUpdates {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.162',
        Title        = 'Security updates is set to installed within 30 days',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Updates',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'dod-macos27-stig:APPL-27-999999',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Needs the update state of each device; the pack reads policy configuration, not device state.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
