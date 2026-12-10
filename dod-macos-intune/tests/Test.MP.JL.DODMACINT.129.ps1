function Test-JLDisablingOfInactiveAccounts {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.129',
        Title        = 'Disabling of inactive accounts is set to after 35 days',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Accounts',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-003080',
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
