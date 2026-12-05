function Test-JLConfigureWindowsNTPClient {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.102',
        Title        = 'Configure Windows NTP Client is set to Enabled: NtpServer <organisation defined>',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Time Providers',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:AuditEventManagement.2',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD sets Configure Windows NTP Client to Enabled with an NtpServer your organisation chooses. The pack cannot know your time source; review it in your policy'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
