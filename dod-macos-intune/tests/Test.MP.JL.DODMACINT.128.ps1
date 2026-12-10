function Test-JLMinimumPasswordAge {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.128',
        Title        = 'Minimum password age is set to 24 hours',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Password policy',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-003070',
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
