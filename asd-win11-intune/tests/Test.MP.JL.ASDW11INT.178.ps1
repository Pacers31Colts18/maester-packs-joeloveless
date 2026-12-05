function Test-JLConnectivityHardeneduncpathsPolHardenedpathsKeyConnectivityHardeneduncpathsPolHardenedpathsValue {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.178',
        Title        = 'Hardened UNC Paths: Name, Value is set to Enabled: RequireMutualAuthentication=1,RequireIntegrity=1, \\*\NETLOGON, \\*\SYSVOL',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Network Provider',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:GroupPolicyProcessing.1',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_connectivity_hardeneduncpaths',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'device_vendor_msft_policy_config_connectivity_hardeneduncpaths_1',

        # Child settings that must be set in the same policy, each to the ChildExpected value in the same position.
        [string[]] $ChildSettingDefinitionId = ('device_vendor_msft_policy_config_connectivity_hardeneduncpaths_pol_hardenedpaths_key', 'device_vendor_msft_policy_config_connectivity_hardeneduncpaths_pol_hardenedpaths_value'),

        # The value each child setting requires (the option id for a choice setting).
        [string[]] $ChildExpected = ('RequireMutualAuthentication=1,RequireIntegrity=1', '\\*\NETLOGON|\\*\SYSVOL'),

        # How each child setting is compared with its ChildExpected: eq, ge, in (values separated by |), exists, ...
        [string[]] $ChildOperator = ('in', 'contains'),

        # Only policies whose name matches this wildcard count, such as 'W11-CIS-*'. Empty uses the JLIntune.PolicyNameFilter setting.
        [string] $PolicyNameFilter,

        # Count policies that are not assigned to anything.
        [bool] $IncludeUnassigned = $false,

        # Pass even when a counted policy sets a value that does not meet the requirement.
        [bool] $AllowConflicts = $false
    )

    $Params = @{
        Source                   = $Source
        Platform                 = $Platform
        SettingDefinitionId      = $SettingDefinitionId
        Operator                 = 'eq'
        Expected                 = $Expected
        ChildSettingDefinitionId = $ChildSettingDefinitionId
        ChildExpected            = $ChildExpected
        ChildOperator            = $ChildOperator
        PolicyNameFilter         = $PolicyNameFilter
        IncludeUnassigned        = $IncludeUnassigned
        AllowConflicts           = $AllowConflicts
    }

    Test-JlIntuneSetting @Params
}
