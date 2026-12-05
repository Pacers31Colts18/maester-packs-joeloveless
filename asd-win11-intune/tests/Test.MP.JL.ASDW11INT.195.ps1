function Test-JLNetBIOSOverTCPIP {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.195',
        Title        = 'NetBIOS over TCP/IP is set to Disabled on every network interface',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'NetBIOS over TCP/IP',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:NetbiosOverTcpip.1',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'NetBIOS over TCP/IP is set per network interface, not by an Intune setting; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
