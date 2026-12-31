function Test-JLComAppleShareddeviceconfigurationLockscreenfootnote {
    [MaesterTest(
        Id           = 'MP.JL.CISIOSINT.L1.044',
        Title        = 'Lock Screen Footnote is configured',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Lock Screen Message',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'cis-intune-ios-l1:LockScreenMessage.1',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Where the setting lives: settingsCatalog, compliance, deviceConfiguration or tenantSetting.
        [ValidateSet('settingsCatalog', 'compliance', 'deviceConfiguration', 'tenantSetting')]
        [string] $Source = 'settingsCatalog',

        # settingsCatalog only: the platform the policy targets.
        [string] $Platform = 'iOS',

        # The settings catalog setting definition id to check.
        [string] $SettingDefinitionId = 'com.apple.shareddeviceconfiguration_lockscreenfootnote',

        # Only policies whose name matches this wildcard count, such as 'W11-CIS-*'. Empty uses the JLIntune.PolicyNameFilter setting.
        [string] $PolicyNameFilter,

        # Count policies that are not assigned to anything.
        [bool] $IncludeUnassigned = $false,

        # Pass even when a counted policy sets a value that does not meet the requirement.
        [bool] $AllowConflicts = $false
    )

    $Params = @{
        Source              = $Source
        Platform            = $Platform
        SettingDefinitionId = $SettingDefinitionId
        Operator            = 'exists'
        PolicyNameFilter    = $PolicyNameFilter
        IncludeUnassigned   = $IncludeUnassigned
        AllowConflicts      = $AllowConflicts
    }

    Test-JlIntuneSetting @Params
}
