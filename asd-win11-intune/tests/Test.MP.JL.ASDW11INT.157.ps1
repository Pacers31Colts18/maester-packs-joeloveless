function Test-JLBitlockerSystemdrivesrequirestartupauthenticationConfiguretpmstartupkeyusagedropdownNameBitlockerSystemdrivesrequirestartupauthenticationConfigurepinusagedropdownNameBitlockerSystemdrivesrequirestartupauthenticationConfiguretpmpinkeyusagedropdownNameBitlockerSystemdrivesrequirestartupauthenticationConfiguretpmusagedropdownName {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.157',
        Title        = 'Require additional authentication at startup: Configure TPM startup key, Configure TPM startup PIN, Configure TPM startup key and PIN, Configure TPM startup is set to Enabled: Allow startup key with TPM, Allow startup PIN with TPM, Allow startup key and PIN with TPM, Do not allow TPM',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Operating System Drives',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:DriveEncryption.17',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_1',

        # Child settings that must be set in the same policy, each to the ChildExpected value in the same position.
        [string[]] $ChildSettingDefinitionId = ('device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_configuretpmstartupkeyusagedropdown_name', 'device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_configurepinusagedropdown_name', 'device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_configuretpmpinkeyusagedropdown_name', 'device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_configuretpmusagedropdown_name'),

        # The value each child setting requires (the option id for a choice setting).
        [string[]] $ChildExpected = ('device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_configuretpmstartupkeyusagedropdown_name_2', 'device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_configurepinusagedropdown_name_2', 'device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_configuretpmpinkeyusagedropdown_name_2', 'device_vendor_msft_bitlocker_systemdrivesrequirestartupauthentication_configuretpmusagedropdown_name_0'),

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
