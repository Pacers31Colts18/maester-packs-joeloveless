function Test-JLNoticeAndConsentBannerTextForRemoteLogin {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.010',
        Title        = 'Notice and consent banner text for remote login is set to the DoW banner',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'SSH',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-000023',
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
