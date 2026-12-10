function Test-JLSystempreferencesDisabledSystemSettingsComAppleWalletSettingsExtension {
    [MaesterTest(
        Id           = 'MP.JL.DODMACINT.088',
        Title        = 'System Settings pane: Wallet and Apple Pay includes Disabled',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'System Settings',
        ResourceType = 'Policy',
        Severity     = 'Medium',
        Control      = 'dod-macos27-stig:APPL-27-002052',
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
        [string[]] $PayloadType = 'com.apple.systempreferences',
        [string[]] $Key = 'DisabledSystemSettings',
        [string[]] $Operator = 'contains',
        [string[]] $Expected = 'com.apple.WalletSettingsExtension',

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
