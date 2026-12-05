function Test-JLSecureBoot {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.061',
        Title        = 'Secure Boot is set to Enabled in the UEFI',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Secure Boot',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:SecureBoot.1',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Secure Boot is set in the UEFI, not by an Intune setting; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
