function Test-JLFirewallMdmstorePrivateprofileDisablestealthmodeipsecsecuredpacketexemption {
    [MaesterTest(
        Id           = 'MP.JL.MSFTDEFINT.117',
        Title        = 'Enable Private Network Firewall: Disable Stealth Mode Ipsec Secured Packet Exemption is set to True: True',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Firewall',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'msft-defint:Firewall.18',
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
        [string] $SettingDefinitionId = 'vendor_msft_firewall_mdmstore_privateprofile_enablefirewall',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'vendor_msft_firewall_mdmstore_privateprofile_enablefirewall_true',

        # Child settings that must be set in the same policy, each to the ChildExpected value in the same position.
        [string[]] $ChildSettingDefinitionId = 'vendor_msft_firewall_mdmstore_privateprofile_disablestealthmodeipsecsecuredpacketexemption',

        # The value each child setting requires (the option id for a choice setting).
        [string[]] $ChildExpected = 'vendor_msft_firewall_mdmstore_privateprofile_disablestealthmodeipsecsecuredpacketexemption_true',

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
