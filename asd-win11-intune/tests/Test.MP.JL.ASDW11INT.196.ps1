function Test-JLNetworkSecurityConfigureEncryptionTypesAllowedForKerberos {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.196',
        Title        = 'Network security: Configure encryption types allowed for Kerberos is set to AES128_HMAC_SHA1, AES256_HMAC_SHA1',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Security Options',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:NetworkAuthentication.1',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'The Intune settings catalog has no setting for Network security: Configure encryption types allowed for Kerberos, so a test of policy cannot see it; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
