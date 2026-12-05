function Test-JLUseACommonSetOfExploitProtectionSettings {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.034',
        Title        = 'Use a common set of exploit protection settings is set to Enabled: <organisation defined>',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Exploit Protection',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:ExploitProtection.1',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD sets this to Enabled with an exploit protection configuration file your organisation builds. The pack cannot judge the contents of that file; review it in your policy'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
