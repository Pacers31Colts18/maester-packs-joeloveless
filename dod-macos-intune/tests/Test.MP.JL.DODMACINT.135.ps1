function Test-JLInstallLogRetention {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.135',
        Title        = 'install.log retention is set to 365 days',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Logging',
        ResourceType = 'Policy',
        Severity     = 'Low',
        Control      = 'dod-macos27-stig:APPL-27-004050',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Set on the Mac by a script or terminal command, not by a configuration profile; the pack reads only Intune custom profiles.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
