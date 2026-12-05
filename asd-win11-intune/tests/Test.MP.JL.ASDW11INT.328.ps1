function Test-JLHideFileExt {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.328',
        Title        = 'HideFileExt is set to REG_DWORD 0',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Displaying file extensions',
        ResourceType = 'Policy',
        Severity     = 'Low',
        Control      = 'asd-win11int:DisplayingFileExtensions.1',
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
