function Test-JLTemporaryAndEmergencyAccountRemoval {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.007',
        Title        = 'Temporary and emergency account removal is set to within 72 hours',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Accounts',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-000012',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Set by a local password policy or a directory service, not by a configuration profile; the pack reads only Intune custom profiles.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
