function Test-JLSpecifyIntranetMicrosoftUpdateServiceLocation {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.059',
        Title        = 'Specify intranet Microsoft update service location is set to Enabled: <server:port>',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Windows Update',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:OperatingSystemPatching.4',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD recommends this only where you use a WSUS server, and the server address is yours to set. Whether you need it and what it should say depends on your organisation; review it in your policy'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
