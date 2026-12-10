function Test-JLMDMEnrollment {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.151',
        Title        = 'MDM enrollment is set to User Approved',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Management',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'dod-macos27-stig:APPL-27-005110',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Enrollment state of the device; check it in the Intune device list.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
