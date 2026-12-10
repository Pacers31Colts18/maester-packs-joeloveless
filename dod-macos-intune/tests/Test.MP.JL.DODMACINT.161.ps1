function Test-JLMacOSVersion {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.161',
        Title        = 'macOS version is set to Supported by Apple',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Updates',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'dod-macos27-stig:APPL-27-006000',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'Needs the OS version of each device; the pack reads policy configuration, not device state.'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
