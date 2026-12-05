function Test-JLDisableNewDMADevicesWhenThisComputerIsLocked {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.142',
        Title        = 'Disable new DMA devices when this computer is locked is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'BitLocker Drive Encryption',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:DriveEncryption.2',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'The Intune settings catalog has no setting for Disable new DMA devices when this computer is locked, so a test of policy cannot see it; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
