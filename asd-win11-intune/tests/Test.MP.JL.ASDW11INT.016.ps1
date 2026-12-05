function Test-JLConfigureProtectedFolders {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.016',
        Title        = 'Configure protected folders is set to Enabled: <organisation defined>',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Controlled Folder Access',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:ControlledFolderAccess.3',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'ASD sets Configure protected folders to Enabled with a list of folders your organisation chooses. The pack cannot know which folders you need protected, so it cannot judge the list; review it in your policy'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
