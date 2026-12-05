function Test-JLConfigureCorporateWindowsErrorReporting {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.256',
        Title        = 'Configure Corporate Windows Error Reporting is set to Enabled: server and port <organisation defined>, Connect using SSL',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Advanced Error Reporting Settings',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:ReportingSystemInformation.3',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD sets Configure Corporate Windows Error Reporting to Enabled with a server and port your organisation chooses. The pack cannot know your reporting server; review it in your policy'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
