function Test-JLDeliveryoptimizationDodownloadmode {
    [MaesterTest(
        Id           = 'MP.JL.DODW11INT.091',
        Title        = 'DO Download Mode is set to any mode except HTTP blended with Internet peering',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Delivery Optimization',
        ResourceType = 'Policy',
        Severity     = 'Low',
        Control      = 'dod-win11-stig:WN11-CC-000206',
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
        [string] $Platform = 'windows10',

        # The settings catalog setting definition id to check.
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_deliveryoptimization_dodownloadmode',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = ('device_vendor_msft_policy_config_deliveryoptimization_dodownloadmode_0', 'device_vendor_msft_policy_config_deliveryoptimization_dodownloadmode_1', 'device_vendor_msft_policy_config_deliveryoptimization_dodownloadmode_2', 'device_vendor_msft_policy_config_deliveryoptimization_dodownloadmode_99', 'device_vendor_msft_policy_config_deliveryoptimization_dodownloadmode_100'),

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
        Operator            = 'in'
        Expected            = $Expected
        PolicyNameFilter    = $PolicyNameFilter
        IncludeUnassigned   = $IncludeUnassigned
        AllowConflicts      = $AllowConflicts
    }

    Test-JlIntuneSetting @Params
}
