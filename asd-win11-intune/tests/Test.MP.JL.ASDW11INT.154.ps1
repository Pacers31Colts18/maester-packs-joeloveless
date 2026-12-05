function Test-JLConfigureUseOfPasswordsForOperatingSystemDrives {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.154',
        Title        = 'Configure use of passwords for operating system drives is set to Enabled: require complexity, minimum length 15',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Operating System Drives',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:DriveEncryption.14',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'The Intune settings catalog has no setting for Configure use of passwords for operating system drives, so a test of policy cannot see it; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
