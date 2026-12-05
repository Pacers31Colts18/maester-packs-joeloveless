function Test-JLEnablePasswordEncryption {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.040',
        Title        = 'Enable password encryption is set to Enabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'LAPS',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:LocalAdministratorAccounts.3',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Intune sets password encryption only when the password is backed up to Active Directory; check it there if you back up to Active Directory'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
