function Test-JLRecoveryLock {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.152',
        Title        = 'Recovery Lock is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Management',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-005120',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Set by an MDM command, not a configuration profile; check it on the device record.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
