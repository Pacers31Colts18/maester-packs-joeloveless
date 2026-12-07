function Test-JLDefenderExcludedprocesses {
    [MaesterTest(
        Id           = 'MP.JL.NCSCW11INT.087',
        Title        = 'Excluded Processes is set to %windir%\System32\ApplicationFrameHost.exe, %windir%\System32\SearchIndexer.exe, %ProgramFiles%\Windows Defender\MSASCuiL.exe, %ProgramFiles%\Windows Defender\MSASCui.exe, %ProgramFiles%\Windows Defender\MpCmdRun.exe, %ProgramFiles%\Windows Defender\MsMpEng.exe, %ProgramFiles%\Windows Defender\NisSrv.exe, %windir%\System32\wlanext.exe, %windir%\System32\Lsalso.exe, %windir%\System32\AppVClient.exe',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Defender',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'ncsc-win11int:Defender.8',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_defender_excludedprocesses',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = ('%windir%\System32\ApplicationFrameHost.exe', '%windir%\System32\SearchIndexer.exe', '%ProgramFiles%\Windows Defender\MSASCuiL.exe', '%ProgramFiles%\Windows Defender\MSASCui.exe', '%ProgramFiles%\Windows Defender\MpCmdRun.exe', '%ProgramFiles%\Windows Defender\MsMpEng.exe', '%ProgramFiles%\Windows Defender\NisSrv.exe', '%windir%\System32\wlanext.exe', '%windir%\System32\Lsalso.exe', '%windir%\System32\AppVClient.exe'),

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
