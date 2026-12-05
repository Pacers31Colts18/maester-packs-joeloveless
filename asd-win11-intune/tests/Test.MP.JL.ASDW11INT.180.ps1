function Test-JLAdmxGrouppolicyCseSecurityCseNobackground11AdmxGrouppolicyCseSecurityCseNochanges11 {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.180',
        Title        = 'Configure security policy processing: Do not apply during periodic background processing, Process even if the Group Policy objects have not changed is set to Enabled: False, True',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Group Policy',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:GroupPolicyProcessing.3',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_admx_grouppolicy_cse_security',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'device_vendor_msft_policy_config_admx_grouppolicy_cse_security_1',

        # Child settings that must be set in the same policy, each to the ChildExpected value in the same position.
        [string[]] $ChildSettingDefinitionId = ('device_vendor_msft_policy_config_admx_grouppolicy_cse_security_cse_nobackground11', 'device_vendor_msft_policy_config_admx_grouppolicy_cse_security_cse_nochanges11'),

        # The value each child setting requires (the option id for a choice setting).
        [string[]] $ChildExpected = ('device_vendor_msft_policy_config_admx_grouppolicy_cse_security_cse_nobackground11_0', 'device_vendor_msft_policy_config_admx_grouppolicy_cse_security_cse_nochanges11_1'),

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
        PolicyNameFilter         = $PolicyNameFilter
        IncludeUnassigned        = $IncludeUnassigned
        AllowConflicts           = $AllowConflicts
    }

    Test-JlIntuneSetting @Params
}
