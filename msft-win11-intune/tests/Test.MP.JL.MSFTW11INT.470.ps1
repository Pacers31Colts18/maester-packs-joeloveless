function Test-JLUserrightsImpersonateclient {
    [MaesterTest(
        Id           = 'MP.JL.MSFTW11INT.470',
        Title        = 'Impersonate Client is set to *S-1-5-32-544, *S-1-5-6, *S-1-5-19, *S-1-5-20, *S-1-5-99-216390572-1995538116-3857911515-2404958512-2623887229',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'User Rights',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'msft-win11int:LocalSecurity.41',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_userrights_impersonateclient',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = ('*S-1-5-32-544', '*S-1-5-6', '*S-1-5-19', '*S-1-5-20', '*S-1-5-99-216390572-1995538116-3857911515-2404958512-2623887229'),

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
