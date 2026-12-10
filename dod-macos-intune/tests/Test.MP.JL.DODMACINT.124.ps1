function Test-JLMultifactorAuthenticationForLogin {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.124',
        Title        = 'Multifactor authentication for login is set to Enforced',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Smart card',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'dod-macos27-stig:APPL-27-003050',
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
