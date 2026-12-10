# Pester tests of the dod-macos-intune pack's own helpers (helpers-local) against faked Graph responses.
# Run: Invoke-Pester ./tests

BeforeAll {
    $pack = Join-Path $PSScriptRoot '../../dod-macos-intune'
    foreach ($folder in 'helpers', 'helpers-local') {
        foreach ($helper in Get-ChildItem -Path (Join-Path $pack $folder) -Filter '*.ps1') { . $helper.FullName }
    }

    # Stand-ins for the Maester commands the helpers call.
    function Invoke-MtGraphRequest {
        param([string] $RelativeUri, [string] $ApiVersion, [string[]] $Select, [hashtable] $QueryParameters)
        $script:GraphCalls.Add($RelativeUri)
        if ($script:GraphError) { throw $script:GraphError }
        if (-not $script:Graph.ContainsKey($RelativeUri)) { throw "Unexpected Graph call: $RelativeUri" }
        $script:Graph[$RelativeUri]
    }
    function Add-MtTestResultDetail {
        param([string] $Result, [string] $SkippedBecause, [switch] $Investigate)
        $script:Detail = [pscustomobject]@{ Result = $Result; SkippedBecause = $SkippedBecause }
    }
    function Get-MtSetting {
        param([string] $Name, $Default)
        $Default
    }

    function ConvertTo-Base64([string] $Text) { [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($Text)) }

    # A .mobileconfig whose PayloadContent is the given <dict> bodies.
    function New-Plist([string[]] $Payloads) {
        $items = ($Payloads | ForEach-Object { "<dict>$_</dict>" }) -join ''
        "<?xml version=`"1.0`" encoding=`"UTF-8`"?>`n<!DOCTYPE plist PUBLIC `"-//Apple//DTD PLIST 1.0//EN`" `"http://www.apple.com/DTDs/PropertyList-1.0.dtd`">`n<plist version=`"1.0`"><dict><key>PayloadContent</key><array>$items</array></dict></plist>"
    }
    function New-Payload([string] $Type, [string] $Body) { "<key>PayloadType</key><string>$Type</string>$Body" }
    function New-Camera([string] $Value) { New-Plist (New-Payload 'com.apple.applicationaccess' "<key>allowCamera</key><$Value/>") }

    # A custom configuration profile in the faked tenant.
    function Add-FakeProfile([string] $Id, [string] $Name, [string] $Plist, [switch] $Unassigned, [switch] $PayloadById) {
        $policy = [pscustomobject]@{ id = $Id; displayName = $Name; '@odata.type' = '#microsoft.graph.macOSCustomConfiguration'; payload = (ConvertTo-Base64 $Plist) }
        $base = "deviceManagement/deviceConfigurations('$Id')"
        if ($PayloadById) {
            $script:Graph[$base] = $policy
            $policy = [pscustomobject]@{ id = $Id; displayName = $Name; '@odata.type' = '#microsoft.graph.macOSCustomConfiguration' }
        }
        $script:Graph['deviceManagement/deviceConfigurations'] = @($script:Graph['deviceManagement/deviceConfigurations']) + $policy
        $script:Graph["$base/assignments"] = if ($Unassigned) { @() } else { @([pscustomobject]@{ target = [pscustomobject]@{ '@odata.type' = '#microsoft.graph.allDevicesAssignmentTarget' } }) }
    }

    function Invoke-ProfileTest([string[]] $PayloadType, [string[]] $Key, [string[]] $Operator, [string[]] $Expected, [hashtable] $Extra = @{}) {
        $script:Detail = $null
        Test-JlIntuneCustomProfileSetting -PayloadType $PayloadType -Key $Key -Operator $Operator -Expected $Expected @Extra
    }
    function Invoke-CameraTest([hashtable] $Extra = @{}) { Invoke-ProfileTest 'com.apple.applicationaccess' 'allowCamera' 'eq' 'false' $Extra }
}

Describe 'Reading a custom profile' {
    It 'reads booleans, numbers, strings and nested lists' {
        $root = ConvertFrom-JlPlist -Payload (ConvertTo-Base64 (New-Plist @(
                    (New-Payload 'com.apple.applicationaccess' '<key>allowCamera</key><false/>')
                    (New-Payload 'com.apple.alr' '<key>DenyList</key><array><dict><key>SigningID</key><array><string>com.apple.FaceTime</string></array></dict></array>')
                    (New-Payload 'com.apple.screensaver' '<key>idleTime</key><integer>900</integer>'))))
        $camera = Get-JlIntuneProfileValue -Root $root -PayloadType 'com.apple.applicationaccess' -Key 'allowCamera'
        $camera.Found | Should -BeTrue
        $camera.Values[0] | Should -BeOfType [bool]
        $camera.Values[0] | Should -BeFalse
        (Get-JlIntuneProfileValue -Root $root -PayloadType 'com.apple.alr' -Key 'DenyList', 'SigningID').Values | Should -Be 'com.apple.FaceTime'
        (Get-JlIntuneProfileValue -Root $root -PayloadType 'com.apple.screensaver' -Key 'idleTime').Values | Should -Be '900'
        (Get-JlIntuneProfileValue -Root $root -PayloadType 'com.apple.screensaver' -Key 'askForPassword').Found | Should -BeFalse
    }

    It 'returns null for <Case>' -ForEach @(
        @{ Case = 'empty text'; Payload = '' }
        @{ Case = 'text that is not base64'; Payload = '%%%' }
        @{ Case = 'binary content'; Payload = [Convert]::ToBase64String([byte[]](48, 128, 6, 9, 42, 134, 72, 0, 255)) }
        @{ Case = 'a binary property list'; Payload = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes('bplist00')) }
        @{ Case = 'cut off XML'; Payload = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes('<plist version="1.0"><dict><key>a')) }
        @{ Case = 'XML that is not a property list'; Payload = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes('<root/>')) }
    ) {
        ConvertFrom-JlPlist -Payload $Payload | Should -BeNullOrEmpty
    }

    It 'does not resolve external references' {
        $secret = Join-Path $TestDrive 'secret.txt'
        Set-Content -LiteralPath $secret -Value 'TOPSECRET'
        $xml = "<?xml version=`"1.0`"?><!DOCTYPE plist [<!ENTITY x SYSTEM `"file:///$($secret -replace '\\', '/')`">]><plist version=`"1.0`"><dict><key>a</key><string>&x;</string></dict></plist>"
        $root = ConvertFrom-JlPlist -Payload (ConvertTo-Base64 $xml)
        "$(if ($root) { $root['a'] })" | Should -Not -Match 'TOPSECRET'
    }

    It 'finds a domain inside ManagedClient.preferences' {
        $body = '<key>PayloadContent</key><dict><key>com.apple.dock</key><dict><key>Forced</key><array><dict><key>mcx_preference_settings</key><dict><key>wvous-tl-corner</key><integer>0</integer></dict></dict></array></dict></dict>'
        $root = ConvertFrom-JlPlist -Payload (ConvertTo-Base64 (New-Plist (New-Payload 'com.apple.ManagedClient.preferences' $body)))
        (Get-JlIntuneProfileValue -Root $root -PayloadType 'com.apple.dock' -Key 'wvous-tl-corner').Values | Should -Be '0'
    }

    It 'passes over a ManagedClient.preferences payload of another domain' {
        $body = '<key>PayloadContent</key><dict><key>com.apple.dock</key><dict><key>Forced</key><array><dict><key>mcx_preference_settings</key><dict><key>wvous-tl-corner</key><integer>0</integer></dict></dict></array></dict></dict>'
        $root = ConvertFrom-JlPlist -Payload (ConvertTo-Base64 (New-Plist (New-Payload 'com.apple.ManagedClient.preferences' $body)))
        (Get-JlIntuneProfileValue -Root $root -PayloadType 'com.apple.MCX' -Key 'timeServer').Found | Should -BeFalse
    }

    It 'gives identical values from two payloads once' {
        $payload = New-Payload 'com.apple.MCX' '<key>DisableGuestAccount</key><true/>'
        $root = ConvertFrom-JlPlist -Payload (ConvertTo-Base64 (New-Plist @($payload, $payload)))
        @((Get-JlIntuneProfileValue -Root $root -PayloadType 'com.apple.MCX' -Key 'DisableGuestAccount').Values).Count | Should -Be 1
    }
}

Describe 'Test-JlIntuneCustomProfileSetting' {
    BeforeEach {
        $script:Graph = @{ 'deviceManagement/deviceConfigurations' = @() }
        $script:GraphCalls = [System.Collections.Generic.List[string]]::new()
        $script:GraphError = $null
    }

    It 'passes on an assigned profile that sets false' {
        Add-FakeProfile 'p1' 'Restrictions' (New-Camera 'false')
        Invoke-CameraTest | Should -BeTrue
        $script:Detail.Result | Should -Match 'Restrictions'
    }

    It 'fails when a second assigned profile conflicts, unless conflicts are allowed' {
        Add-FakeProfile 'p1' 'Restrictions' (New-Camera 'false')
        Add-FakeProfile 'p2' 'Exceptions' (New-Camera 'true')
        Invoke-CameraTest | Should -BeFalse
        $script:Detail.Result | Should -Match 'Restrictions'
        $script:Detail.Result | Should -Match 'Exceptions'
        Invoke-CameraTest @{ AllowConflicts = $true } | Should -BeTrue
    }

    It 'ignores unassigned profiles unless asked' {
        Add-FakeProfile 'p1' 'Restrictions' (New-Camera 'false') -Unassigned
        Invoke-CameraTest | Should -BeFalse
        Invoke-CameraTest @{ IncludeUnassigned = $true } | Should -BeTrue
    }

    It 'passes includes only when every counted list has the item' {
        $items = { param($List) New-Plist (New-Payload 'com.apple.SetupAssistant.managed' "<key>SkipSetupItems</key><array>$List</array>") }
        Add-FakeProfile 'p1' 'Setup' (& $items '<string>AppleID</string><string>Siri</string>')
        $setting = 'com.apple.SetupAssistant.managed', 'SkipSetupItems', 'contains', 'Siri'
        Invoke-ProfileTest @setting | Should -BeTrue
        Add-FakeProfile 'p2' 'Other setup' (& $items '<string>AppleID</string>')
        Invoke-ProfileTest @setting | Should -BeFalse
    }

    It 'fails when one of several settings is missing, and names it' {
        Add-FakeProfile 'p1' 'Guest' (New-Plist (New-Payload 'com.apple.MCX' '<key>DisableGuestAccount</key><true/>'))
        Invoke-ProfileTest 'com.apple.MCX', 'com.apple.MCX' 'DisableGuestAccount', 'EnableGuestAccount' 'eq', 'eq' 'true', 'false' | Should -BeFalse
        $script:Detail.Result | Should -Match 'EnableGuestAccount'
    }

    It 'passes several settings spread over profiles, with a key path and keys with dots and spaces' {
        Add-FakeProfile 'p1' 'Passwords' (New-Plist (New-Payload 'com.apple.mobiledevice.passwordpolicy' '<key>customRegex</key><dict><key>passwordContentRegex</key><string>^(?=.*[a-z]).*$</string></dict>'))
        Add-FakeProfile 'p2' 'Others' (New-Plist @(
                (New-Payload '.GlobalPreferences' '<key>com.apple.autologout.AutoLogOutDelay</key><integer>86400</integer>')
                (New-Payload 'com.apple.assistant.support' '<key>Siri Data Sharing Opt-In Status</key><integer>2</integer>')))
        $types = 'com.apple.mobiledevice.passwordpolicy', '.GlobalPreferences', 'com.apple.assistant.support'
        $keys = 'customRegex/passwordContentRegex', 'com.apple.autologout.AutoLogOutDelay', 'Siri Data Sharing Opt-In Status'
        Invoke-ProfileTest $types $keys 'exists', 'le', 'eq' '', '86400', '2' | Should -BeTrue
    }

    It 'names an unreadable profile and does not count it' {
        Add-FakeProfile 'p1' 'Signed profile' 'not a property list'
        Invoke-CameraTest | Should -BeFalse
        $script:Detail.Result | Should -Match 'Not read.*Signed profile'
    }

    It 'reads the profile by id when the list has no payload' {
        Add-FakeProfile 'p1' 'Restrictions' (New-Camera 'false') -PayloadById
        Invoke-CameraTest | Should -BeTrue
        $script:GraphCalls | Should -Contain "deviceManagement/deviceConfigurations('p1')"
    }

    It 'leaves out profiles the name filter does not match' {
        Add-FakeProfile 'p1' 'Restrictions' (New-Camera 'false')
        Invoke-CameraTest @{ PolicyNameFilter = 'STIG-*' } | Should -BeFalse
    }

    It 'skips on access denied' {
        $script:GraphError = '403 Forbidden'
        Invoke-CameraTest | Should -BeNullOrEmpty
        $script:Detail.SkippedBecause | Should -Be 'NotAuthorized'
    }

    It 'refuses lists of different lengths' {
        { Invoke-ProfileTest 'a', 'b' 'k' 'eq' 'v' } | Should -Throw '*one item per setting*'
    }
}

Describe 'Built STIG tests refuse values that do not comply' {
    BeforeAll {
        $script:Tests = Join-Path $PSScriptRoot '../../dod-macos-intune/tests'

        # Runs a built test's own settings (its parameter defaults) against one profile holding $Body.
        function Invoke-BuiltTest([string] $Number, [string] $Body) {
            $ast = [System.Management.Automation.Language.Parser]::ParseFile((Join-Path $script:Tests "Test.MP.JL.DODMACINT.$Number.ps1"), [ref]$null, [ref]$null)
            $defaults = @{}
            foreach ($p in $ast.FindAll({ $args[0] -is [System.Management.Automation.Language.ParameterAst] }, $true)) {
                if ($p.DefaultValue) { $defaults[$p.Name.VariablePath.UserPath] = $p.DefaultValue.SafeGetValue() }
            }
            $script:GraphCalls = [System.Collections.Generic.List[string]]::new()
            $script:GraphError = $null
            $script:Graph = @{ 'deviceManagement/deviceConfigurations' = @() }
            Add-FakeProfile 'p1' 'Profile' (New-Plist (New-Payload $defaults.PayloadType $Body))
            Invoke-ProfileTest $defaults.PayloadType $defaults.Key $defaults.Operator $defaults.Expected
        }
        function New-PatternBody([string] $Pattern) { "<key>customRegex</key><dict><key>passwordContentRegex</key><string>$Pattern</string></dict>" }
    }

    It 'password pattern <Pattern> gives <Result>' -ForEach @(
        @{ Pattern = '^(?=.*[A-Z])(?=.*[a-z]).*$'; Result = $true }
        @{ Pattern = '^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9]).*$'; Result = $true }
        @{ Pattern = '^(?=.*[a-z]).*$'; Result = $false }
        @{ Pattern = '^(?=.*[a-z])(?=.*[a-z]).*$'; Result = $false }
        @{ Pattern = '^(?=.*[A-Z])(?=.*[0-9]).*$'; Result = $false }
    ) {
        Invoke-BuiltTest '127' (New-PatternBody $Pattern) | Should -Be $Result
    }

    It 'maximum password age <Days> gives <Result>' -ForEach @(
        @{ Days = -1; Result = $false }
        @{ Days = 0; Result = $false }
        @{ Days = 1; Result = $true }
        @{ Days = 180; Result = $true }
        @{ Days = 181; Result = $false }
    ) {
        Invoke-BuiltTest '117' "<key>maxPINAgeInDays</key><integer>$Days</integer>" | Should -Be $Result
    }

    It 'time server <Server> gives <Result>' -ForEach @(
        @{ Server = 'time.nist.gov'; Result = $true }
        @{ Server = 'time.nist.gov.example.com'; Result = $false }
        @{ Server = 'timeXnist.gov'; Result = $false }
        @{ Server = 'time.nist.gov tick.usno.navy.mil'; Result = $false }
        @{ Server = 'tick.usno.navy.mil'; Result = $false }
    ) {
        Invoke-BuiltTest '030' "<key>timeServer</key><string>$Server</string>" | Should -Be $Result
    }

    It 'unlocking another user''s session with screenUnlockMode <Mode> gives <Result>' -ForEach @(
        @{ Mode = 1; Result = $true }
        @{ Mode = 2; Result = $false }
    ) {
        Invoke-BuiltTest '023' "<key>screenUnlockMode</key><integer>$Mode</integer>" | Should -Be $Result
    }

    It 'does not tell the reader to script a device state: MP.JL.DODMACINT.<_>' -ForEach '115', '137', '147', '150', '151', '152', '161', '162' {
        $text = Get-Content -LiteralPath (Join-Path $script:Tests "Test.MP.JL.DODMACINT.$_.md") -Raw
        $text | Should -Not -Match 'remediation or platform script|script that sets it'
    }
}
