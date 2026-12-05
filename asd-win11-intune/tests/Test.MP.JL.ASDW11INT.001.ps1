function Test-JLAdmxMicrosoftdefenderantivirusExploitguardAsrRules {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.001',
        Title        = 'Configure Attack Surface Reduction rules is set to Enabled: the 16 ASD rules in Block mode',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Attack Surface Reduction',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:AttackSurfaceReduction.1',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_admx_microsoftdefenderantivirus_exploitguard_asr_rules',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'device_vendor_msft_policy_config_admx_microsoftdefenderantivirus_exploitguard_asr_rules_1',

        # Child settings that must be set in the same policy, each to the ChildExpected value in the same position.
        [string[]] $ChildSettingDefinitionId = ('device_vendor_msft_policy_config_admx_microsoftdefenderantivirus_exploitguard_asr_rules_exploitguard_asr_rules_key', 'device_vendor_msft_policy_config_admx_microsoftdefenderantivirus_exploitguard_asr_rules_exploitguard_asr_rules_value'),

        # The value each child setting requires (the option id for a choice setting).
        [string[]] $ChildExpected = ('56a863a9-875e-4185-98a7-b882c64b5ce5|7674ba52-37eb-4a4f-a9a1-f0f9a1619a2c|d4f940ab-401b-4efc-aadc-ad5f3c50688a|9e6c4e1f-7d60-472f-ba1a-a39ef669e4b2|be9ba2d9-53ea-4cdc-84e5-9b1eeee46550|01443614-cd74-433a-b99e-2ecdc07bfc25|5beb7efe-fd9a-4556-801d-275e5ffc04cc|d3e037e1-3eb8-44c8-a917-57927947596d|3b576869-a4ec-4529-8536-b80a7769e899|75668c1f-73b5-4cf0-bb93-3ecf5cb7cc84|26190899-1602-49e8-8b27-eb1d0a1ce869|e6db77e5-3df2-4cf1-b95a-636979351e5b|d1e49aac-8f56-4280-b9ba-993a6d77406c|b2b3f03d-6a65-4f7b-a9c7-1c7ef74a9ba4|92e97fa1-2edf-4476-bdd6-9dd0b4dddc7b|c1db55ab-c21a-4637-bb3f-a12568109d35', '1'),

        # How each child setting is compared with its ChildExpected: eq, ge, in (values separated by |), exists, ...
        [string[]] $ChildOperator = ('contains', 'in'),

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
