function Test-JLLocalpoliciessecurityoptionsInteractivelogonMachineinactivitylimitV2 {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.285',
        Title        = 'Interactive Logon Machine Inactivity Limit is set to 900 seconds or fewer, but not 0',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Local Policies Security Options',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:SessionLocking.6',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_localpoliciessecurityoptions_interactivelogon_machineinactivitylimit_v2',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = '^(?:[1-9][0-9]?|[1-8][0-9][0-9]|900)$',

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
        Operator            = 'match'
        Expected            = $Expected
        PolicyNameFilter    = $PolicyNameFilter
        IncludeUnassigned   = $IncludeUnassigned
        AllowConflicts      = $AllowConflicts
    }

    Test-JlIntuneSetting @Params
}
