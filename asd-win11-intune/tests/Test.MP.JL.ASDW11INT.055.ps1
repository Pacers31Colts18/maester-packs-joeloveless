function Test-JLConfigureAutomaticUpdatesScheduledInstallTime {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.055',
        Title        = 'Configure Automatic Updates: Scheduled install time is set to <organisation defined>',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Windows Update',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:OperatingSystemPatching.1.3',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD leaves the scheduled install time to the organisation. Any time is valid, so the pack cannot call one wrong; review it in your policy'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
