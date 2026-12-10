function Test-JLApplicationaccessNewFamilyControlsEnabledPathBlackListUsers {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.148',
        Title        = 'Software installation under /Users/ is set to Blocked',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Applications',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-005080',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Per setting, same position in each list: the payload type, the key (/ goes into a dictionary or list), how it
        # is compared, and the required value.
        [string[]] $PayloadType = ('com.apple.applicationaccess.new', 'com.apple.applicationaccess.new'),
        [string[]] $Key = ('familyControlsEnabled', 'pathBlackList'),
        [string[]] $Operator = ('eq', 'contains'),
        [string[]] $Expected = ('true', '/Users/'),

        # Only profiles whose name matches this wildcard count, such as 'STIG-macOS-*'. Empty uses the JLIntune.PolicyNameFilter setting.
        [string] $PolicyNameFilter,

        # Count profiles that are not assigned to anything.
        [bool] $IncludeUnassigned = $false,

        # Pass even when a counted profile sets a value that does not meet the requirement.
        [bool] $AllowConflicts = $false
    )

    $Params = @{
        PayloadType         = $PayloadType
        Key                 = $Key
        Operator            = $Operator
        Expected            = $Expected
        PolicyNameFilter    = $PolicyNameFilter
        IncludeUnassigned   = $IncludeUnassigned
        AllowConflicts      = $AllowConflicts
    }

    Test-JlIntuneCustomProfileSetting @Params
}
