function Test-JLChooseHowBitLockerProtectedRemovableDrivesCanBeRecovered {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.159',
        Title        = 'Choose how BitLocker-protected removable drives can be recovered is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Removable Data Drives',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:DriveEncryption.19',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'The Intune settings catalog has no setting for Choose how BitLocker-protected removable drives can be recovered, so a test of policy cannot see it; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
