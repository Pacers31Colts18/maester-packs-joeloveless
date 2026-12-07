function Test-JLWindows10DeviceFirmwareConfigurationInterfaceBootFromBuiltInNetworkAdapters {
    [MaesterTest(
        Id           = 'MP.JL.NCSCW11INT.232',
        Title        = 'bootFromBuiltInNetworkAdapters is set to notConfigured',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Surface DFCI',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'ncsc-win11int:SurfaceDFCI.2',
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
        [string] $Source = 'deviceConfiguration',

        # compliance / deviceConfiguration only: the policy type, such as #microsoft.graph.windows10CompliancePolicy.
        [string] $ODataType = '#microsoft.graph.windows10DeviceFirmwareConfigurationInterface',

        # The property to check, dots for nested.
        [string] $Property = 'bootFromBuiltInNetworkAdapters',

        # The value the recommendation requires (the option id for a choice setting).
        [string[]] $Expected = 'notConfigured',

        # Only policies whose name matches this wildcard count, such as 'W11-CIS-*'. Empty uses the JLIntune.PolicyNameFilter setting.
        [string] $PolicyNameFilter,

        # Count policies that are not assigned to anything.
        [bool] $IncludeUnassigned = $false,

        # Pass even when a counted policy sets a value that does not meet the requirement.
        [bool] $AllowConflicts = $false
    )

    $Params = @{
        Source              = $Source
        ODataType           = $ODataType
        Property            = $Property
        Operator            = 'eq'
        Expected            = $Expected
        PolicyNameFilter    = $PolicyNameFilter
        IncludeUnassigned   = $IncludeUnassigned
        AllowConflicts      = $AllowConflicts
    }

    Test-JlIntuneSetting @Params
}
