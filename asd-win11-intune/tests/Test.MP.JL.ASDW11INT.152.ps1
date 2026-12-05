function Test-JLBitlockerSystemdrivesrecoveryoptionsOsallowdraNameBitlockerSystemdrivesrecoveryoptionsOsrecoverypasswordusagedropdownNameBitlockerSystemdrivesrecoveryoptionsOsrecoverykeyusagedropdownNameBitlockerSystemdrivesrecoveryoptionsOshiderecoverypageNameBitlockerSystemdrivesrecoveryoptionsOsactivedirectorybackupNameBitlockerSystemdrivesrecoveryoptionsOsrequireactivedirectorybackupNameBitlockerSystemdrivesrecoveryoptionsOsactivedirectorybackupdropdownName {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.152',
        Title        = 'Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent, Configure user storage of BitLocker recovery information, OSRecoveryKeyUsageDropDown_Name, Omit recovery options from the BitLocker setup wizard, Save BitLocker recovery information to AD DS for operating system drives, Do not enable BitLocker until recovery information is stored to AD DS for operating system drives, Configure storage of BitLocker recovery information to AD DS is set to Enabled: True, Allow 48-digit recovery password, Allow 256-bit recovery key, True, True, True, Store recovery passwords and key packages',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Operating System Drives',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'asd-win11int:DriveEncryption.12',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_1',

        # Child settings that must be set in the same policy, each to the ChildExpected value in the same position.
        [string[]] $ChildSettingDefinitionId = ('device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osallowdra_name', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osrecoverypasswordusagedropdown_name', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osrecoverykeyusagedropdown_name', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_oshiderecoverypage_name', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osactivedirectorybackup_name', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osrequireactivedirectorybackup_name', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osactivedirectorybackupdropdown_name'),

        # The value each child setting requires (the option id for a choice setting).
        [string[]] $ChildExpected = ('device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osallowdra_name_1', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osrecoverypasswordusagedropdown_name_2', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osrecoverykeyusagedropdown_name_2', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_oshiderecoverypage_name_1', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osactivedirectorybackup_name_1', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osrequireactivedirectorybackup_name_1', 'device_vendor_msft_bitlocker_systemdrivesrecoveryoptions_osactivedirectorybackupdropdown_name_1'),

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
