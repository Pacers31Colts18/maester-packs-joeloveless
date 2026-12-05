function Test-JLAllowSecureBootForIntegrityValidation {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.151',
        Title        = 'Allow Secure Boot for integrity validation is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Operating System Drives',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:DriveEncryption.11',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'The Intune settings catalog has no setting for Allow Secure Boot for integrity validation, so a test of policy cannot see it; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
