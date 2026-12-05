function Test-JLSafeModeBlockNonAdmins {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.257',
        Title        = 'SafeModeBlockNonAdmins is set to REG_DWORD 1',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Safe Mode',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:SafeMode.1',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD sets this registry value with Group Policy preferences; Intune has no setting for it, so check it on the devices or in the script that sets it'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
