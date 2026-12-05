function Test-JLNameOfAdministratorAccountToManage {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.041',
        Title        = 'Name of administrator account to manage is set to Disabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'LAPS',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:LocalAdministratorAccounts.4',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Disabled means the setting is left unconfigured, which a test of configured policies cannot show'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
