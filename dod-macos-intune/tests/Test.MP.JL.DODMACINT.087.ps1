function Test-JLScreenSharingAndRemoteDesktop {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.087',
        Title        = 'Screen Sharing and Remote Desktop is set to Disabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Network and sharing',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-002050',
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
