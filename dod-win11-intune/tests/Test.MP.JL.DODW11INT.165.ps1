function Test-JLUserrightsDenyremotedesktopserviceslogon {
    [MaesterTest(
        Id           = 'MP.JL.DODW11INT.165',
        Title        = 'Deny Remote Desktop Services Log On includes Guests',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'User Rights',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-win11-stig:WN11-UR-000090',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_userrights_denyremotedesktopserviceslogon',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'Guests',

        # Values asked for only in some cases (regular expressions): when one matches no value, a pass is Investigate.
        [string[]] $InvestigateExpected = ('^(?!ADD YOUR\b).*\bEnterprise Admins$|-519$', '^(?!ADD YOUR\b).*\bDomain Admins$|-512$', '^Local account$|^\*?S-1-5-113$'),

        # Why a missing InvestigateExpected value needs a look rather than a fail.
        [string] $InvestigateReason = 'Only domain-joined devices need these: Entra-joined devices have no domain admin groups. On domain-joined devices, add them to the policy (Privileged Access Workstations that manage Active Directory leave out the admin groups).',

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
        Operator            = 'contains'
        Expected            = $Expected
        InvestigateExpected = $InvestigateExpected
        InvestigateReason   = $InvestigateReason
        PolicyNameFilter    = $PolicyNameFilter
        IncludeUnassigned   = $IncludeUnassigned
        AllowConflicts      = $AllowConflicts
    }

    Test-JlIntuneSetting @Params
}
