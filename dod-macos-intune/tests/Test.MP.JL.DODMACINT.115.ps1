function Test-JLSystemKeychainCertificates {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.115',
        Title        = 'System keychain certificates is set to from approved authorities',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Certificates',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-003001',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Needs a review of the certificates on the device against the approved list.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
