function Test-JLComAppleMcxComAppleEnergysaverPortableBatterypowerWakeOnLan {
    [MaesterTest(
        Id           = 'MP.JL.CISMACINT.L1.090',
        Title        = 'Wake on LAN is set to False',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Energy Saver',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'cis-intune-macos-l1:EnergySaver.8',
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
        [string] $Platform = 'macOS',

        # The settings catalog setting definition id to check.
        [string] $SettingDefinitionId = 'com.apple.mcx_com.apple.energysaver.portable.batterypower_wake on lan',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'com.apple.mcx_com.apple.energysaver.portable.batterypower_wake on lan_0',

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
        Operator            = 'eq'
        Expected            = $Expected
        PolicyNameFilter    = $PolicyNameFilter
        IncludeUnassigned   = $IncludeUnassigned
        AllowConflicts      = $AllowConflicts
    }

    Test-JlIntuneSetting @Params
}
