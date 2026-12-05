function Test-JLAllowLogOnThroughRemoteDesktopServices {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.251',
        Title        = 'Allow log on through Remote Desktop Services is set to Remote Desktop Users',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'User Rights',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:RemoteDesktopServices.13',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'The Intune settings catalog has no setting for Allow log on through Remote Desktop Services, so a test of policy cannot see it; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
