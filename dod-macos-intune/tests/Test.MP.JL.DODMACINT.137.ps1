function Test-JLSystemIntegrityProtection {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.137',
        Title        = 'System Integrity Protection is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'System protection',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'dod-macos27-stig:APPL-27-005001',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'A device security state set in Recovery mode, not by a configuration profile; check it on the device.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
