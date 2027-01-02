# Pester tests of the helpers in shared/helpers against faked Graph responses. Run: Invoke-Pester ./tests
# Without a tenant the engine skips every pack test (ServiceNotConnected) and never runs the helpers, so this is what
# proves the decision logic.

BeforeAll {
    foreach ($helper in Get-ChildItem -Path (Join-Path $PSScriptRoot '../../shared/helpers') -Filter '*.ps1') { . $helper.FullName }

    # Stand-ins for the Maester commands the helpers call.
    function Invoke-MtGraphRequest {
        param([string] $RelativeUri, [string] $ApiVersion, [string[]] $Select, [hashtable] $QueryParameters)
        $script:GraphCalls.Add($RelativeUri)
        # The policy list's query: the calls after it, such as a policy's assignments, have none.
        if ($RelativeUri -eq 'deviceManagement/deviceCompliancePolicies') { $script:GraphQuery = $QueryParameters }
        if ($script:GraphError) { throw $script:GraphError }
        if (-not $script:Graph.ContainsKey($RelativeUri)) { throw "Unexpected Graph call: $RelativeUri" }
        $script:Graph[$RelativeUri]
    }
    function Add-MtTestResultDetail {
        param([string] $Result, [string] $SkippedBecause, [switch] $Investigate)
        $script:Detail = [pscustomobject]@{ Result = $Result; SkippedBecause = $SkippedBecause; Investigate = $Investigate.IsPresent }
    }
    function Get-MtSetting {
        param([string] $Name, $Default)
        if ($script:Settings.ContainsKey($Name)) { return $script:Settings[$Name] }
        $Default
    }

    $script:SettingId = 'device_vendor_msft_policy_config_abovelock_allowcortanaabovelock'
    $script:Block = "$($script:SettingId)_0"
    $script:Allow = "$($script:SettingId)_1"

    function New-FakePolicy([string] $Id, [string] $Name, [string] $Value, [string[]] $Targets = @('AllDevices'), [hashtable] $Children = @{}) {
        $base = "deviceManagement/configurationPolicies('$Id')"
        # Children as the settings catalog nests them under a choice: SettingDefinitionId = value.
        $childInstances = @(foreach ($childId in $Children.Keys) {
                [pscustomobject]@{
                    '@odata.type'       = '#microsoft.graph.deviceManagementConfigurationChoiceSettingInstance'
                    settingDefinitionId = $childId
                    choiceSettingValue  = [pscustomobject]@{ value = $Children[$childId]; children = @() }
                }
            })
        $script:Graph["$base/settings"] = @([pscustomobject]@{
                settingInstance = [pscustomobject]@{
                    '@odata.type'       = '#microsoft.graph.deviceManagementConfigurationChoiceSettingInstance'
                    settingDefinitionId = $script:SettingId
                    choiceSettingValue  = [pscustomobject]@{ value = $Value; children = $childInstances }
                }
            })
        $script:Graph["$base/assignments"] = @(foreach ($t in $Targets) {
                $type = if ($t -eq 'AllDevices') { '#microsoft.graph.allDevicesAssignmentTarget' } else { '#microsoft.graph.groupAssignmentTarget' }
                [pscustomobject]@{ target = [pscustomobject]@{ '@odata.type' = $type; groupId = $t } }
            })
        [pscustomobject]@{ id = $Id; name = $Name; platforms = 'windows10' }
    }

    function Invoke-CortanaTest([hashtable] $Extra = @{}) {
        $script:Detail = $null
        Test-JlIntuneSetting -Source settingsCatalog -Platform windows10 -SettingDefinitionId $script:SettingId -Operator eq -Expected $script:Block @Extra
    }
}

Describe 'JlIntune helpers' {
    BeforeEach {
        $script:Graph = @{}
        $script:GraphCalls = [System.Collections.Generic.List[string]]::new()
        $script:GraphError = $null
        $script:Settings = @{}
        $script:JlIntuneGroupNames = @{ 'g1' = 'W11 Devices' }
    }

    Describe 'Test-JlIntuneValue' {
        It '<Operator> <Expected> against <Actual> is <Result>' -ForEach @(
            @{ Actual = @('a'); Operator = 'eq'; Expected = 'A'; Result = $true }
            @{ Actual = @('a', 'b'); Operator = 'eq'; Expected = 'a'; Result = $false }
            @{ Actual = @(); Operator = 'eq'; Expected = 'a'; Result = $false }
            @{ Actual = @('b'); Operator = 'ne'; Expected = 'a'; Result = $true }
            @{ Actual = @('15'); Operator = 'ge'; Expected = 14; Result = $true }
            @{ Actual = @('13'); Operator = 'ge'; Expected = 14; Result = $false }
            @{ Actual = @('x'); Operator = 'lt'; Expected = 5; Result = $false }
            @{ Actual = @('a', 'b'); Operator = 'in'; Expected = @('a', 'b', 'c'); Result = $true }
            @{ Actual = @('a', 'd'); Operator = 'in'; Expected = @('a', 'b'); Result = $false }
            @{ Actual = @('a'); Operator = 'notIn'; Expected = @('b'); Result = $true }
            @{ Actual = @('a', 'b', 'c'); Operator = 'contains'; Expected = @('a', 'c'); Result = $true }
            @{ Actual = @('a'); Operator = 'contains'; Expected = @('a', 'c'); Result = $false }
            @{ Actual = @('abc'); Operator = 'match'; Expected = '^a'; Result = $true }
            @{ Actual = @('x'); Operator = 'exists'; Expected = $null; Result = $true }
            @{ Actual = @(); Operator = 'exists'; Expected = $null; Result = $false }
        ) {
            Test-JlIntuneValue -Actual $Actual -Operator $Operator -Expected $Expected | Should -Be $Result
        }

        It 'treats a well-known account as the same whether it is a name or a SID: <Operator> <Expected> against <Actual>' -ForEach @(
            @{ Actual = @('*S-1-5-32-544'); Operator = 'eq'; Expected = 'BUILTIN\Administrators'; Result = $true }
            @{ Actual = @('BUILTIN\Administrators'); Operator = 'eq'; Expected = '*S-1-5-32-544'; Result = $true }
            @{ Actual = @('S-1-5-32-544'); Operator = 'eq'; Expected = 'BUILTIN\Administrators'; Result = $true }
            @{ Actual = @('*S-1-5-32-545'); Operator = 'eq'; Expected = 'BUILTIN\Administrators'; Result = $false }
            @{ Actual = @('*S-1-5-32-555', '*S-1-5-32-544'); Operator = 'in'; Expected = @('BUILTIN\Remote Desktop Users', 'BUILTIN\Administrators'); Result = $true }
            @{ Actual = @('*S-1-5-32-555', '*S-1-5-32-546'); Operator = 'in'; Expected = @('BUILTIN\Remote Desktop Users', 'BUILTIN\Administrators'); Result = $false }
            @{ Actual = @('*S-1-5-113', '*S-1-5-32-544'); Operator = 'contains'; Expected = @('BUILTIN\Administrators', 'NT AUTHORITY\Local account'); Result = $true }
            @{ Actual = @('Local account'); Operator = 'contains'; Expected = @('NT AUTHORITY\Local account'); Result = $true }
            @{ Actual = @('*S-1-5-113'); Operator = 'contains'; Expected = @('BUILTIN\Administrators', 'NT AUTHORITY\Local account'); Result = $false }
            @{ Actual = @('*S-1-5-32-546'); Operator = 'notIn'; Expected = @('BUILTIN\Administrators'); Result = $true }
            @{ Actual = @('*S-1-5-32-544'); Operator = 'notIn'; Expected = @('BUILTIN\Administrators'); Result = $false }
            @{ Actual = @('*S-1-5-32-544'); Operator = 'ne'; Expected = 'BUILTIN\Administrators'; Result = $false }
            @{ Actual = @('*S-1-5-21-1-2-3-512'); Operator = 'eq'; Expected = '*S-1-5-21-1-2-3-512'; Result = $true }
            @{ Actual = @('*S-1-5-21-1-2-3-512'); Operator = 'eq'; Expected = '*S-1-5-21-1-2-3-513'; Result = $false }
        ) {
            Test-JlIntuneValue -Actual $Actual -Operator $Operator -Expected $Expected | Should -Be $Result
        }

        It 'throws on a non-numeric expected value for a numeric operator' {
            { Test-JlIntuneValue -Actual @('1') -Operator gt -Expected 'abc' } | Should -Throw '*numeric*'
        }
    }

    Describe 'ConvertTo-JlIntuneSettingList' {
        It 'flattens group settings and their children' {
            $instance = [pscustomobject]@{
                '@odata.type'       = '#microsoft.graph.deviceManagementConfigurationGroupSettingCollectionInstance'
                settingDefinitionId = 'parent'
                groupSettingCollectionValue = @([pscustomobject]@{
                        children = @([pscustomobject]@{
                                '@odata.type'       = '#microsoft.graph.deviceManagementConfigurationSimpleSettingInstance'
                                settingDefinitionId = 'child'
                                simpleSettingValue  = [pscustomobject]@{ value = 30 }
                            })
                    })
            }
            $list = @(ConvertTo-JlIntuneSettingList -Instance $instance)
            $list.Id | Should -Be 'parent', 'child'
            $list[0].IsGroup | Should -BeTrue
            $list[1].Values | Should -Be 30
        }

        It 'splits a comma-separated simple setting collection value' {
            $instance = [pscustomobject]@{
                '@odata.type'                = '#microsoft.graph.deviceManagementConfigurationSimpleSettingCollectionInstance'
                settingDefinitionId          = 'list'
                simpleSettingCollectionValue = @([pscustomobject]@{ value = 'passwords, autofill, extensions' })
            }
            $list = @(ConvertTo-JlIntuneSettingList -Instance $instance)
            $list.Id | Should -Be 'list'
            $list[0].Values | Should -Be 'passwords', 'autofill', 'extensions'
        }
    }

    Describe 'Test-JlIntuneSetting' {
        It 'passes when an assigned policy blocks it and none conflicts' {
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block)
            Invoke-CortanaTest | Should -BeTrue
            $script:Detail.Result | Should -Match 'Well done'
            $script:Detail.Result | Should -Match '\| W11-CIS-L1 \| .+ \| All devices \| Yes \|'
        }

        It 'fails when no policy configures it' {
            $script:Graph['deviceManagement/configurationPolicies'] = @()
            Invoke-CortanaTest | Should -BeFalse
            $script:Detail.Result | Should -Match 'No settingsCatalog policy in scope configures this setting'
        }

        It 'fails on a conflicting assigned policy, and passes with AllowConflicts' {
            $script:Graph['deviceManagement/configurationPolicies'] = @(
                New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block
                New-FakePolicy 'p2' 'Legacy' $script:Allow @('g1')
            )
            Invoke-CortanaTest | Should -BeFalse
            $script:Detail.Result | Should -Match '1 assigned policy/policies set a conflicting value'
            $script:Detail.Result | Should -Match 'W11 Devices'
            Invoke-CortanaTest @{ AllowConflicts = $true } | Should -BeTrue
        }

        It 'does not count an unassigned policy unless IncludeUnassigned' {
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'Draft' $script:Block @())
            Invoke-CortanaTest | Should -BeFalse
            $script:Detail.Result | Should -Match 'not counted: unassigned'
            Invoke-CortanaTest @{ IncludeUnassigned = $true } | Should -BeTrue
        }

        It 'ignores policies for other platforms' {
            $mac = New-FakePolicy 'p1' 'Mac' $script:Block
            $mac.platforms = 'macOS'
            $script:Graph['deviceManagement/configurationPolicies'] = @($mac)
            Invoke-CortanaTest | Should -BeFalse
        }

        It 'uses the PolicyNameFilter parameter before the JLIntune.PolicyNameFilter setting' {
            $script:Graph['deviceManagement/configurationPolicies'] = @(
                New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block
                New-FakePolicy 'p2' 'Legacy' $script:Allow
            )
            $script:Settings['JLIntune.PolicyNameFilter'] = 'W11-CIS-*'
            Invoke-CortanaTest | Should -BeTrue
            $script:Detail.Result | Should -Match 'in policies named `W11-CIS-\*`'
            Invoke-CortanaTest @{ PolicyNameFilter = 'Legacy' } | Should -BeFalse
        }

        It 'skips as NotAuthorized on a 403 and rethrows any other error' {
            $script:GraphError = [System.Exception]::new('Response status code does not indicate success: 403 (Forbidden).')
            Invoke-CortanaTest | Should -BeNullOrEmpty
            $script:Detail.SkippedBecause | Should -Be 'NotAuthorized'
            $script:GraphError = [System.Exception]::new('Response status code does not indicate success: 400 (BadRequest).')
            { Invoke-CortanaTest } | Should -Throw '*400*'
        }

        It 'takes Expected as a one-element string array, as the test parameter passes it' {
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block)
            [string[]] $expected = $script:Block
            Test-JlIntuneSetting -Source settingsCatalog -Platform windows10 -SettingDefinitionId $script:SettingId -Operator eq -Expected $expected | Should -BeTrue
            $script:Detail.Result | Should -Match "eq $($script:Block)"
        }

        It 'returns exactly one boolean' {
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block)
            $out = @(Invoke-CortanaTest)
            $out.Count | Should -Be 1
            $out[0] | Should -BeOfType [bool]
        }

        It 'with child settings, passes only when the setting and every child match in the same policy' {
            $child = @{ ChildSettingDefinitionId = 'smb_driver'; ChildExpected = 'smb_driver_4' }
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block -Children @{ smb_driver = 'smb_driver_4' })
            Invoke-CortanaTest $child | Should -BeTrue
            $script:Detail.Result | Should -Match 'with `smb_driver` eq smb_driver_4 in the same policy'
            # The value cell is escaped for Markdown (underscores too).
            $script:Detail.Result | Should -Match ([regex]::Escape("| $($script:Block -replace '_', '\_'); smb\_driver\_4 |"))

            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block -Children @{ smb_driver = 'smb_driver_2' })
            Invoke-CortanaTest $child | Should -BeFalse

            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block)
            Invoke-CortanaTest $child | Should -BeFalse
            $script:Detail.Result | Should -Match 'smb_driver: \(not set\)'
        }

        It 'escapes Markdown in the configured value, so \\*\NETLOGON shows as written' {
            $children = @{ ChildSettingDefinitionId = 'path'; ChildExpected = '\\*\NETLOGON|\\*\SYSVOL'; ChildOperator = 'contains' }
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block -Children @{ path = '\\*\NETLOGON' })
            Invoke-CortanaTest $children | Should -BeFalse
            $script:Detail.Result | Should -Match ([regex]::Escape('; \\\\\*\\NETLOGON |'))
            ConvertTo-JlIntuneCell -Text 'a|b' | Should -Be 'a\|b'
        }

        It 'does not take a child setting from another policy' {
            $script:Graph['deviceManagement/configurationPolicies'] = @(
                New-FakePolicy 'p1' 'Parent only' $script:Block
                New-FakePolicy 'p2' 'Other' $script:Block -Children @{ smb_driver = 'smb_driver_2' }
            )
            Invoke-CortanaTest @{ ChildSettingDefinitionId = 'smb_driver'; ChildExpected = 'smb_driver_4' } | Should -BeFalse
        }

        It 'refuses child ids and values that do not pair up' {
            { Invoke-CortanaTest @{ ChildSettingDefinitionId = 'a', 'b'; ChildExpected = 'a_1' } } | Should -Throw '*in pairs*'
            { Invoke-CortanaTest @{ ChildSettingDefinitionId = 'a', 'b'; ChildExpected = 'a_1', 'b_1'; ChildOperator = 'ge' } } | Should -Throw '*one operator per child*'
        }

        It 'compares each child with its own ChildOperator: ge, in (values split by |) and exists' {
            $children = @{ ChildSettingDefinitionId = 'size', 'protocol', 'path'; ChildExpected = '32768', 'protocol_0|protocol_1', ''; ChildOperator = 'ge', 'in', 'exists' }
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block -Children @{ size = '65536'; protocol = 'protocol_1'; path = 'C:\any\path.log' })
            Invoke-CortanaTest $children | Should -BeTrue
            $script:Detail.Result | Should -Match 'with `size` ge 32768, with `protocol` in protocol_0, protocol_1, with `path` is configured in the same policy'

            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block -Children @{ size = '16384'; protocol = 'protocol_1'; path = 'C:\any\path.log' })
            Invoke-CortanaTest $children | Should -BeFalse
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block -Children @{ size = '65536'; protocol = 'protocol_2'; path = 'C:\any\path.log' })
            Invoke-CortanaTest $children | Should -BeFalse
            $script:Graph['deviceManagement/configurationPolicies'] = @(New-FakePolicy 'p1' 'W11-CIS-L1' $script:Block -Children @{ size = '65536'; protocol = 'protocol_1' })
            Invoke-CortanaTest $children | Should -BeFalse
        }

        It 'with several settings, passes only when each passes on its own, with one Expected for all or one per setting' {
            # As Energy Saver: the same timer under Desktop Power, Laptop Battery Power and Laptop Power.
            $timers = 'desktop_timer', 'battery_timer', 'portable_timer'
            $setPolicy = {
                param([hashtable] $Values)
                $script:Graph["deviceManagement/configurationPolicies('m1')/settings"] = @(foreach ($id in $Values.Keys) {
                        [pscustomobject]@{ settingInstance = [pscustomobject]@{
                                '@odata.type'       = '#microsoft.graph.deviceManagementConfigurationSimpleSettingInstance'
                                settingDefinitionId = $id
                                simpleSettingValue  = [pscustomobject]@{ value = $Values[$id] }
                            } }
                    })
                $script:Graph["deviceManagement/configurationPolicies('m1')/assignments"] = @([pscustomobject]@{ target = [pscustomobject]@{ '@odata.type' = '#microsoft.graph.allDevicesAssignmentTarget' } })
                $script:Graph['deviceManagement/configurationPolicies'] = @([pscustomobject]@{ id = 'm1'; name = 'MAC-CIS-L1'; platforms = 'macOS' })
            }
            $test = { param($Expected, $Operator = 'match') Test-JlIntuneSetting -Source settingsCatalog -Platform macOS -SettingDefinitionId $timers -Operator $Operator -Expected $Expected }

            & $setPolicy @{ desktop_timer = 10; battery_timer = 5; portable_timer = 1 }
            & $test '^([1-9]|10)$' | Should -BeTrue
            $script:Detail.Result | Should -Match 'Well done. Every setting'
            $script:Detail.Result | Should -Match '\| battery\\_timer \| MAC-CIS-L1 \| 5 \| All devices \| Yes \|'

            & $setPolicy @{ desktop_timer = 10; battery_timer = 0; portable_timer = 1 }
            & $test '^([1-9]|10)$' | Should -BeFalse
            $script:Detail.Result | Should -Match '1 of 3 settings are not configured as required\. battery\\_timer: no assigned policy'

            # A setting no policy configures fails the test and still has a row.
            & $setPolicy @{ desktop_timer = 10; battery_timer = 5 }
            & $test '^([1-9]|10)$' | Should -BeFalse
            $script:Detail.Result | Should -Match '\| portable\\_timer \| \(none in scope\) \| \(not set\) \| \| No \|'

            # One value per setting, in the same order (a choice setting's option id differs per setting).
            & $setPolicy @{ desktop_timer = 'desktop_timer_0'; battery_timer = 'battery_timer_0'; portable_timer = 'portable_timer_0' }
            & $test @('desktop_timer_0', 'battery_timer_0', 'portable_timer_0') 'eq' | Should -BeTrue
            & $test @('desktop_timer_0', 'battery_timer_1', 'portable_timer_0') 'eq' | Should -BeFalse
            { & $test @('desktop_timer_0', 'battery_timer_0') 'eq' } | Should -Throw '*one value for all of them, or one per setting*'
            { Test-JlIntuneSetting -Source settingsCatalog -Platform macOS -SettingDefinitionId $timers -Operator eq -Expected x -ChildSettingDefinitionId c -ChildExpected c_1 } | Should -Throw '*one SettingDefinitionId*'
        }

        It 'with InvestigateExpected, makes a pass Investigate when a pattern matches no value, and leaves a fail a fail' {
            # As the DoD STIG's Deny access from network: Guests is required, the domain groups only on domain systems.
            $right = 'device_vendor_msft_policy_config_userrights_denyaccessfromnetwork'
            $setPolicy = {
                param([string[]] $Values)
                $script:Graph["deviceManagement/configurationPolicies('u1')/settings"] = @([pscustomobject]@{ settingInstance = [pscustomobject]@{
                            '@odata.type'                = '#microsoft.graph.deviceManagementConfigurationSimpleSettingCollectionInstance'
                            settingDefinitionId          = $right
                            simpleSettingCollectionValue = @($Values | ForEach-Object { [pscustomobject]@{ value = $_ } })
                        } })
                $script:Graph["deviceManagement/configurationPolicies('u1')/assignments"] = @([pscustomobject]@{ target = [pscustomobject]@{ '@odata.type' = '#microsoft.graph.allDevicesAssignmentTarget' } })
                $script:Graph['deviceManagement/configurationPolicies'] = @([pscustomobject]@{ id = 'u1'; name = 'DoD STIG'; platforms = 'windows10' })
            }
            $investigate = @('^(?!ADD YOUR\b).*\bDomain Admins$|-512$', '^Local account$|^\*?S-1-5-113$')
            $test = { Test-JlIntuneSetting -Source settingsCatalog -Platform windows10 -SettingDefinitionId $right -Operator contains -Expected @('Guests') -InvestigateExpected $investigate -InvestigateReason 'Domain systems only.' }

            & $setPolicy @('Guests', 'CONTOSO\Domain Admins', 'Local account')
            & $test | Should -BeTrue
            $script:Detail.Investigate | Should -BeFalse
            $script:Detail.Result | Should -Match 'Well done'

            # A SID counts; DISA's placeholder text does not.
            & $setPolicy @('Guests', '*S-1-5-21-1-2-3-512', '*S-1-5-113')
            & $test | Should -BeTrue
            $script:Detail.Investigate | Should -BeFalse
            & $setPolicy @('Guests', 'ADD YOUR DOMAIN ADMINS', 'Local account')
            & $test | Should -BeTrue
            $script:Detail.Investigate | Should -BeTrue
            $script:Detail.Result | Should -Match 'Investigate\. The setting meets the requirement, but no passing policy sets `\^\(\?!ADD YOUR.+Domain systems only\.'
            $script:Detail.Result | Should -Not -Match 'Local account\$'

            # Guests missing: Failed, not Investigate.
            & $setPolicy @('CONTOSO\Domain Admins', 'Local account')
            & $test | Should -BeFalse
            $script:Detail.Investigate | Should -BeFalse

            { Test-JlIntuneSetting -Source settingsCatalog -Platform windows10 -SettingDefinitionId $right -Operator contains -Expected Guests -InvestigateExpected 'x' } | Should -Throw '*needs -InvestigateReason*'
            { Test-JlIntuneSetting -Source settingsCatalog -Platform windows10 -SettingDefinitionId 'a', 'b' -Operator eq -Expected x -InvestigateExpected 'x' -InvestigateReason 'r' } | Should -Throw '*one SettingDefinitionId*'
        }

        It 'checks a property path for the other sources' {
            $script:Graph['deviceManagement/deviceCompliancePolicies'] = @([pscustomobject]@{ id = 'c1'; displayName = 'W11 Compliance'; '@odata.type' = '#microsoft.graph.windows10CompliancePolicy'; bitLockerEnabled = $true })
            $script:Graph["deviceManagement/deviceCompliancePolicies('c1')/assignments"] = @([pscustomobject]@{ target = [pscustomobject]@{ '@odata.type' = '#microsoft.graph.allDevicesAssignmentTarget' } })
            Test-JlIntuneSetting -Source compliance -ODataType '#microsoft.graph.windows10CompliancePolicy' -Property bitLockerEnabled -Operator eq -Expected $true | Should -BeTrue
        }

        It 'leaves out a configuration profile that leaves the property at Not configured (false)' {
            $script:Graph['deviceManagement/deviceConfigurations'] = @(
                [pscustomobject]@{ id = 'd1'; displayName = 'IOS Restrictions'; '@odata.type' = '#microsoft.graph.iosGeneralDeviceConfiguration'; iCloudBlockBackup = $true }
                [pscustomobject]@{ id = 'd2'; displayName = 'IOS Wallpaper'; '@odata.type' = '#microsoft.graph.iosGeneralDeviceConfiguration'; iCloudBlockBackup = $false }
            )
            foreach ($id in 'd1', 'd2') { $script:Graph["deviceManagement/deviceConfigurations('$id')/assignments"] = @([pscustomobject]@{ target = [pscustomobject]@{ '@odata.type' = '#microsoft.graph.allDevicesAssignmentTarget' } }) }
            $test = { Test-JlIntuneSetting -Source deviceConfiguration -ODataType '#microsoft.graph.iosGeneralDeviceConfiguration' -Property iCloudBlockBackup -Operator eq -Expected true }
            & $test | Should -BeTrue
            $script:Detail.Result | Should -Not -Match 'IOS Wallpaper'
            # Only Not configured: no profile requires it.
            $script:Graph['deviceManagement/deviceConfigurations'] = @($script:Graph['deviceManagement/deviceConfigurations'][1])
            & $test | Should -BeFalse
        }

        It 'checks a compliance policy action, read only for that test' {
            $action = { param($Type, $Hours) [pscustomobject]@{ actionType = $Type; gracePeriodHours = $Hours } }
            $policy = {
                param($Hours)
                [pscustomobject]@{ id = 'c1'; displayName = 'IOS Compliance'; '@odata.type' = '#microsoft.graph.iosCompliancePolicy'; securityBlockJailbrokenDevices = $true
                    scheduledActionsForRule = @([pscustomobject]@{ scheduledActionConfigurations = @((& $action notification 240), (& $action block $Hours)) })
                }
            }
            $script:Graph["deviceManagement/deviceCompliancePolicies('c1')/assignments"] = @([pscustomobject]@{ target = [pscustomobject]@{ '@odata.type' = '#microsoft.graph.allDevicesAssignmentTarget' } })
            $block = @{ Source = 'compliance'; ODataType = '#microsoft.graph.iosCompliancePolicy'; Property = 'scheduledActionsForRule.scheduledActionConfigurations[actionType=block].gracePeriodHours'; Operator = 'eq'; Expected = '0' }
            $script:Graph['deviceManagement/deviceCompliancePolicies'] = @(& $policy 0)
            Test-JlIntuneSetting @block | Should -BeTrue
            $script:GraphQuery['$expand'] | Should -Be 'scheduledActionsForRule($expand=scheduledActionConfigurations)'
            $script:Graph['deviceManagement/deviceCompliancePolicies'] = @(& $policy 24)
            Test-JlIntuneSetting @block | Should -BeFalse
            # No action of that type: not configured.
            $script:Graph['deviceManagement/deviceCompliancePolicies'] = @([pscustomobject]@{ id = 'c1'; displayName = 'IOS Compliance'; '@odata.type' = '#microsoft.graph.iosCompliancePolicy'; securityBlockJailbrokenDevices = $true; scheduledActionsForRule = @() })
            Test-JlIntuneSetting @block | Should -BeFalse
            # Other compliance tests don't ask Graph for the actions.
            $script:Graph['deviceManagement/deviceCompliancePolicies'] = @(& $policy 0)
            Test-JlIntuneSetting -Source compliance -ODataType '#microsoft.graph.iosCompliancePolicy' -Property securityBlockJailbrokenDevices -Operator eq -Expected true | Should -BeTrue
            $script:GraphQuery | Should -BeNullOrEmpty
        }

        It 'checks a tenant setting, which every device gets and false is a value of' {
            $script:Graph['deviceManagement/settings'] = [pscustomobject]@{ secureByDefault = $true; deviceComplianceCheckinThresholdDays = 7 }
            $tenant = { param($Property, $Operator, $Expected) Test-JlIntuneSetting -Source tenantSetting -Property $Property -Operator $Operator -Expected $Expected -PolicyNameFilter 'Nothing*' }
            & $tenant secureByDefault eq true | Should -BeTrue
            $script:Detail.Result | Should -Match 'Compliance policy settings \| True \| All devices \| Yes'
            $script:Detail.Result | Should -Not -Match 'Counts'
            & $tenant deviceComplianceCheckinThresholdDays le 7 | Should -BeTrue
            $script:Graph['deviceManagement/settings'] = [pscustomobject]@{ secureByDefault = $false; deviceComplianceCheckinThresholdDays = 30 }
            & $tenant secureByDefault eq true | Should -BeFalse
            $script:Detail.Result | Should -Match 'Compliance policy settings \| False \| All devices \| No'
            & $tenant deviceComplianceCheckinThresholdDays le 7 | Should -BeFalse
        }

        It 'leaves out a compliance policy that leaves the property at Not configured (false)' {
            $script:Graph['deviceManagement/deviceCompliancePolicies'] = @(
                [pscustomobject]@{ id = 'c1'; displayName = 'W11 Compliance'; '@odata.type' = '#microsoft.graph.windows10CompliancePolicy'; bitLockerEnabled = $true }
                [pscustomobject]@{ id = 'c2'; displayName = 'W11 Defender'; '@odata.type' = '#microsoft.graph.windows10CompliancePolicy'; bitLockerEnabled = $false }
            )
            foreach ($id in 'c1', 'c2') { $script:Graph["deviceManagement/deviceCompliancePolicies('$id')/assignments"] = @([pscustomobject]@{ target = [pscustomobject]@{ '@odata.type' = '#microsoft.graph.allDevicesAssignmentTarget' } }) }
            Test-JlIntuneSetting -Source compliance -ODataType '#microsoft.graph.windows10CompliancePolicy' -Property bitLockerEnabled -Operator eq -Expected 'TRUE' | Should -BeTrue
            $script:Detail.Result | Should -Not -Match 'W11 Defender'
            # Only Not configured: no policy requires it.
            $script:Graph['deviceManagement/deviceCompliancePolicies'] = @($script:Graph['deviceManagement/deviceCompliancePolicies'][1])
            Test-JlIntuneSetting -Source compliance -ODataType '#microsoft.graph.windows10CompliancePolicy' -Property bitLockerEnabled -Operator eq -Expected 'TRUE' | Should -BeFalse
        }
    }
}
