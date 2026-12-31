function Test-JLDdmLatestsoftwareupdateInstalltime {
    [MaesterTest(
        Id           = 'MP.JL.CISMACINT.L1.029',
        Title        = 'Enforce Latest Software Update Version: Install Time is set to True: 02:00',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Software Update Enforce Latest',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'cis-intune-macos-l1:SoftwareUpdateEnforceLatest.3',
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
        [string] $SettingDefinitionId = 'ddm-latestsoftwareupdate_enforcelatestsoftwareupdateversion',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'ddm-latestsoftwareupdate_enforcelatestsoftwareupdateversion_0',

        # Child settings that must be set in the same policy, each to the ChildExpected value in the same position.
        [string[]] $ChildSettingDefinitionId = 'ddm-latestsoftwareupdate_installtime',

        # The value each child setting requires (the option id for a choice setting).
        [string[]] $ChildExpected = '02:00',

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
