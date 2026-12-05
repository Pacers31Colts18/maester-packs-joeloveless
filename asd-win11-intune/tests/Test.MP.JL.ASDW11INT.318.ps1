function Test-JLHostsFileEntry255255255255Wpad {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.318',
        Title        = 'hosts file entry 255.255.255.255 wpad is set to Present',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Web Proxy Auto Discovery',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:WebProxyAutoDiscoveryProtocol.1',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD disables WPAD with a hosts file entry, which no Intune setting writes; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
