function Test-JLMeasuredBoot {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.060',
        Title        = 'Measured Boot is set to Used on workstations that support it',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Measured Boot',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:MeasuredBoot.1',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Measured Boot is a hardware and firmware capability, not an Intune setting; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
