function Test-JLDefenderExcludedpaths {
    [MaesterTest(
        Id           = 'MP.JL.NCSCW11INT.086',
        Title        = 'Excluded Paths is set to %ProgramFiles%\Microsoft\, %ProgramFiles%\Windows Defender Advanced Threat Protection\, %ProgramFiles%\Windows Defender\, %ProgramFiles(x86)%\Windows Defender\, %windir%\Security\Database\*.chk, %windir%\Security\Database\\.edb, windir%\Security\Database\*.jrs, %windir%\Security\Database\*.log, %windir%\Security\Database\*.sdb, %windir%\Security\Database\*.xml, %windir%\Security\Database\*.csv, %windir%\Security\Database\*.cmtx, %windir%\SoftwareDistribution\Datastore\Datastore.edb, %windir%\SoftwareDistribution\Datastore\Logs\edb*.jrs, %windir%\SoftwareDistribution\Datastore\\\\Logs\edb.chk, %windir%\SoftwareDistribution\Datastore\Logs\tmp.edb, %windir%\SoftwareDistribution\Datastore\Logs\res*.log, %windir%\SoftwareDistribution\Datastore\Logs\res*.jrs, %ProgramFiles(x86)%\Microsoft Intune Management Extension\Content\, %windir%\IMECache\',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Defender',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'ncsc-win11int:Defender.7',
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
        [string] $SettingDefinitionId = 'device_vendor_msft_policy_config_defender_excludedpaths',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = ('%ProgramFiles%\Microsoft\', '%ProgramFiles%\Windows Defender Advanced Threat Protection\', '%ProgramFiles%\Windows Defender\', '%ProgramFiles(x86)%\Windows Defender\', '%windir%\Security\Database\*.chk', '%windir%\Security\Database\\.edb', 'windir%\Security\Database\*.jrs', '%windir%\Security\Database\*.log', '%windir%\Security\Database\*.sdb', '%windir%\Security\Database\*.xml', '%windir%\Security\Database\*.csv', '%windir%\Security\Database\*.cmtx', '%windir%\SoftwareDistribution\Datastore\Datastore.edb', '%windir%\SoftwareDistribution\Datastore\Logs\edb*.jrs', '%windir%\SoftwareDistribution\Datastore\\\\Logs\edb.chk', '%windir%\SoftwareDistribution\Datastore\Logs\tmp.edb', '%windir%\SoftwareDistribution\Datastore\Logs\res*.log', '%windir%\SoftwareDistribution\Datastore\Logs\res*.jrs', '%ProgramFiles(x86)%\Microsoft Intune Management Extension\Content\', '%windir%\IMECache\'),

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
