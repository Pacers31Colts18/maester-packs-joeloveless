# DoD Windows 11 STIG

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [DoD Windows 11 STIG](https://www.cyber.mil/stigs/gpo) v2.11. One test per setting; tests are numbered in the order they were added (MP.JL.DODW11INT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/dod-win11-intune
    Connect-Maester
    Invoke-Maester -Pack JL.DODW11INT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./dod-win11-intune | Select-Object -ExpandProperty Parameters` lists them):

| Parameter | Default | Effect |
| --- | --- | --- |
| `Source` | per test | `settingsCatalog`, `compliance` or `deviceConfiguration`. |
| `Platform` | per test | settingsCatalog: the platform the policy targets, such as `windows10`. |
| `SettingDefinitionId` | per test | settingsCatalog: the setting checked. (`Property` and `ODataType` for the other sources.) |
| `Expected` | per test | The value the recommendation requires. |
| `PolicyNameFilter` | none | Only policies whose name matches this wildcard count. |
| `IncludeUnassigned` | `false` | Count policies that are not assigned to anything. |
| `AllowConflicts` | `false` | Pass even when a counted policy sets a conflicting value. |

Changing `Source`, `Platform`, `SettingDefinitionId` or `Expected` in the config changes what the test checks; the
result row records that the value came from `Config`. Set a filter for every test at once with `GlobalSettings`, or
tune one test with `TestSettings`, in `maester-config.json`:

```json
{
  "GlobalSettings": { "JLIntune.PolicyNameFilter": "W11-CIS-*" }
}
```

## Moving to a new benchmark version

The benchmark's name and version are set in one place: `tests/frameworks/dod-win11-stig.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## dod-win11-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.DODW11INT.001 | WN11-00-000031 | Require additional authentication at startup: Configure TPM startup PIN is set to Enabled: Require startup PIN with TPM | High |
| MP.JL.DODW11INT.002 | WN11-00-000032 | Configure minimum PIN length for startup: Minimum characters is set to Enabled: 6 or more | Medium |
| MP.JL.DODW11INT.003 | WN11-00-000126 | Block all consumer Microsoft account user authentication is set to Enabled | Medium |
| MP.JL.DODW11INT.004 | WN11-00-000150 | Enable Structured Exception Handling Overwrite Protection (SEHOP) is set to Enabled | High |
| MP.JL.DODW11INT.005 | WN11-00-000165 | Configure SMB v1 server is set to Disabled | Medium |
| MP.JL.DODW11INT.006 | WN11-00-000170 | Configure SMB v1 client driver: Configure MrxSmb10 driver is set to Enabled: Disable driver (recommended) | Medium |
| MP.JL.DODW11INT.007 | WN11-AC-000020 | Device Password Enabled: Device Password History is set to Enabled: 24 or more | Medium |
| MP.JL.DODW11INT.008 | WN11-AC-000025 | Device Password Enabled: Device Password Expiration is set to Enabled: 1 to 180 | Medium |
| MP.JL.DODW11INT.009 | WN11-AC-000030 | Minimum Password Age is at least 1 day | Medium |
| MP.JL.DODW11INT.010 | WN11-AC-000035 | Device Password Enabled: Min Device Password Length is set to Enabled: 14 or more | Medium |
| MP.JL.DODW11INT.011 | WN11-AU-000005 | Account Logon Audit Credential Validation includes Failure | Medium |
| MP.JL.DODW11INT.012 | WN11-AU-000010 | Account Logon Audit Credential Validation includes Success | Medium |
| MP.JL.DODW11INT.013 | WN11-AU-000030 | Audit Security Group Management includes Success | Medium |
| MP.JL.DODW11INT.014 | WN11-AU-000035 | Audit User Account Management includes Failure | Medium |
| MP.JL.DODW11INT.015 | WN11-AU-000040 | Audit User Account Management includes Success | Medium |
| MP.JL.DODW11INT.016 | WN11-AU-000045 | Detailed Tracking Audit PNP Activity includes Success | Medium |
| MP.JL.DODW11INT.017 | WN11-AU-000050 | Detailed Tracking Audit Process Creation includes Success | Medium |
| MP.JL.DODW11INT.018 | WN11-AU-000054 | Account Logon Logoff Audit Account Lockout includes Failure | Medium |
| MP.JL.DODW11INT.019 | WN11-AU-000060 | Account Logon Logoff Audit Group Membership includes Success | Medium |
| MP.JL.DODW11INT.020 | WN11-AU-000065 | Account Logon Logoff Audit Logoff includes Success | Medium |
| MP.JL.DODW11INT.021 | WN11-AU-000070 | Account Logon Logoff Audit Logon includes Failure | Medium |
| MP.JL.DODW11INT.022 | WN11-AU-000075 | Account Logon Logoff Audit Logon includes Success | Medium |
| MP.JL.DODW11INT.023 | WN11-AU-000080 | Audit Special Logon includes Success | Medium |
| MP.JL.DODW11INT.024 | WN11-AU-000081 | Audit File Share Access includes Failure | Medium |
| MP.JL.DODW11INT.025 | WN11-AU-000082 | Audit File Share Access includes Success | Medium |
| MP.JL.DODW11INT.026 | WN11-AU-000083 | Object Access Audit Other Object Access Events includes Success | Medium |
| MP.JL.DODW11INT.027 | WN11-AU-000084 | Object Access Audit Other Object Access Events includes Failure | Medium |
| MP.JL.DODW11INT.028 | WN11-AU-000085 | Object Access Audit Removable Storage includes Failure | Medium |
| MP.JL.DODW11INT.029 | WN11-AU-000090 | Object Access Audit Removable Storage includes Success | Medium |
| MP.JL.DODW11INT.030 | WN11-AU-000100 | Audit Changes to Audit Policy includes Success | Medium |
| MP.JL.DODW11INT.031 | WN11-AU-000105 | Audit Authentication Policy Change includes Success | Medium |
| MP.JL.DODW11INT.032 | WN11-AU-000107 | Audit Authorization Policy Change includes Success | Medium |
| MP.JL.DODW11INT.033 | WN11-AU-000110 | Privilege Use Audit Sensitive Privilege Use includes Failure | Medium |
| MP.JL.DODW11INT.034 | WN11-AU-000115 | Privilege Use Audit Sensitive Privilege Use includes Success | Medium |
| MP.JL.DODW11INT.035 | WN11-AU-000120 | System Audit IPsec Driver includes Failure | Medium |
| MP.JL.DODW11INT.036 | WN11-AU-000130 | System Audit Other System Events includes Success | Medium |
| MP.JL.DODW11INT.037 | WN11-AU-000135 | System Audit Other System Events includes Failure | Medium |
| MP.JL.DODW11INT.038 | WN11-AU-000140 | System Audit Security State Change includes Success | Medium |
| MP.JL.DODW11INT.039 | WN11-AU-000150 | Audit Security System Extension includes Success | Medium |
| MP.JL.DODW11INT.040 | WN11-AU-000155 | System Audit System Integrity includes Failure | Medium |
| MP.JL.DODW11INT.041 | WN11-AU-000160 | System Audit System Integrity includes Success | Medium |
| MP.JL.DODW11INT.042 | WN11-AU-000500 | Specify the maximum log file size (KB): Application log maximum size (KB) is set to Enabled: 32,768 or more | Medium |
| MP.JL.DODW11INT.043 | WN11-AU-000505 | Specify the maximum log file size (KB): Security log maximum size (KB) is set to Enabled: 5,120,000 or more | Medium |
| MP.JL.DODW11INT.044 | WN11-AU-000510 | Specify the maximum log file size (KB): System log maximum size (KB) is set to Enabled: 32,768 or more | Medium |
| MP.JL.DODW11INT.045 | WN11-AU-000555 | Policy Change Audit Other Policy Change Events includes Failure | Medium |
| MP.JL.DODW11INT.046 | WN11-AU-000560 | Audit Other Logon Logoff Events includes Success | Medium |
| MP.JL.DODW11INT.047 | WN11-AU-000565 | Audit Other Logon Logoff Events includes Failure | Medium |
| MP.JL.DODW11INT.048 | WN11-AU-000570 | Object Access Audit Detailed File Share includes Failure | Medium |
| MP.JL.DODW11INT.049 | WN11-AU-000575 | Policy Change Audit MPSSVC Rule Level Policy Change includes Success | Medium |
| MP.JL.DODW11INT.050 | WN11-AU-000580 | Policy Change Audit MPSSVC Rule Level Policy Change includes Failure | Medium |
| MP.JL.DODW11INT.051 | WN11-AU-000583 | Object Access Audit Handle Manipulation includes Failure | Medium |
| MP.JL.DODW11INT.052 | WN11-AU-000585 | Detailed Tracking Audit Process Creation includes Failure | Medium |
| MP.JL.DODW11INT.053 | WN11-AU-000586 | Object Access Audit Registry includes Success | Medium |
| MP.JL.DODW11INT.054 | WN11-AU-000587 | Privilege Use Audit Sensitive Privilege Use includes Success (WN11-AU-000587) | Medium |
| MP.JL.DODW11INT.055 | WN11-AU-000588 | Privilege Use Audit Sensitive Privilege Use includes Failure (WN11-AU-000588) | Medium |
| MP.JL.DODW11INT.056 | WN11-AU-000589 | Object Access Audit Registry includes Failure | Medium |
| MP.JL.DODW11INT.057 | WN11-CC-000010 | Prevent enabling lock screen slide show is set to Enabled | Medium |
| MP.JL.DODW11INT.058 | WN11-CC-000020 | MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing): DisableIPSourceRoutingIPv6 is set to Enabled: Highest protection, source routing is completely disabled | Medium |
| MP.JL.DODW11INT.059 | WN11-CC-000025 | MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing): DisableIPSourceRouting is set to Enabled: Highest protection, source routing is completely disabled | Medium |
| MP.JL.DODW11INT.060 | WN11-CC-000030 | MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes is set to Disabled | Low |
| MP.JL.DODW11INT.061 | WN11-CC-000035 | MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers is set to Enabled | Low |
| MP.JL.DODW11INT.062 | WN11-CC-000037 | Apply UAC restrictions to local accounts on network logons is set to Enabled | Medium |
| MP.JL.DODW11INT.063 | WN11-CC-000038 | WDigest Authentication (disabling may require KB2871997) is set to Disabled | Medium |
| MP.JL.DODW11INT.064 | WN11-CC-000040 | Enable Insecure Guest Logons is set to Disabled | Medium |
| MP.JL.DODW11INT.065 | WN11-CC-000044 | Prohibit use of Internet Connection Sharing on your DNS domain network is set to Enabled | Medium |
| MP.JL.DODW11INT.066 | WN11-CC-000050 | Hardened UNC Paths: Name, Value is set to Enabled: \\*\SYSVOL and \\*\NETLOGON, RequireMutualAuthentication=1, RequireIntegrity=1 | Medium |
| MP.JL.DODW11INT.067 | WN11-CC-000055 | Minimize the number of simultaneous connections to the Internet or a Windows Domain: Minimize Policy Options is set to Enabled: 3 = Prevent Wi-Fi when on Ethernet | Medium |
| MP.JL.DODW11INT.068 | WN11-CC-000060 | Prohibit connection to non-domain networks when connected to domain authenticated network is set to Enabled | Medium |
| MP.JL.DODW11INT.069 | WN11-CC-000066 | Include command line in process creation events is set to Enabled | Medium |
| MP.JL.DODW11INT.070 | WN11-CC-000068 | Remote host allows delegation of non-exportable credentials is set to Enabled | Medium |
| MP.JL.DODW11INT.071 | WN11-CC-000085 | Boot-Start Driver Initialization Policy: Choose the boot-start drivers that can be initialized is set to Enabled: Good only, Good and unknown, or Good, unknown and bad but critical | Medium |
| MP.JL.DODW11INT.072 | WN11-CC-000090 | Configure registry policy processing: Process even if the Group Policy objects have not changed is set to Enabled: True | Medium |
| MP.JL.DODW11INT.073 | WN11-CC-000100 | Turn off downloading of print drivers over HTTP is set to Enabled | Medium |
| MP.JL.DODW11INT.074 | WN11-CC-000105 | Turn off Internet download for Web publishing and online ordering wizards is set to Enabled | Medium |
| MP.JL.DODW11INT.075 | WN11-CC-000110 | Turn off printing over HTTP is set to Enabled | Medium |
| MP.JL.DODW11INT.076 | WN11-CC-000115 | Support device authentication using certificate is set to Enabled | Medium |
| MP.JL.DODW11INT.077 | WN11-CC-000120 | Do not display network selection UI is set to Enabled | Medium |
| MP.JL.DODW11INT.078 | WN11-CC-000130 | Enumerate local users on domain-joined computers is set to Disabled | Medium |
| MP.JL.DODW11INT.079 | WN11-CC-000145 | Require a password when a computer wakes (on battery) is set to Enabled | Medium |
| MP.JL.DODW11INT.080 | WN11-CC-000150 | Require a password when a computer wakes (plugged in) is set to Enabled | Medium |
| MP.JL.DODW11INT.081 | WN11-CC-000155 | Configure Solicited Remote Assistance is set to Disabled | High |
| MP.JL.DODW11INT.082 | WN11-CC-000165 | Restrict Unauthenticated RPC clients: RPC Runtime Unauthenticated Client Restriction to Apply is set to Enabled: Authenticated | Medium |
| MP.JL.DODW11INT.083 | WN11-CC-000170 | Allow Microsoft accounts to be optional is set to Enabled | Low |
| MP.JL.DODW11INT.084 | WN11-CC-000175 | Turn off Inventory Collector is set to Enabled | Low |
| MP.JL.DODW11INT.085 | WN11-CC-000180 | Disallow Autoplay for non-volume devices is set to Enabled | High |
| MP.JL.DODW11INT.086 | WN11-CC-000185 | Set the default behavior for AutoRun: Default AutoRun Behavior is set to Enabled: Do not execute any autorun commands | High |
| MP.JL.DODW11INT.087 | WN11-CC-000190 | Turn off Autoplay: Turn off Autoplay on is set to Enabled: All drives | High |
| MP.JL.DODW11INT.088 | WN11-CC-000195 | Facial Features Use Enhanced Anti Spoofing is set to true | Medium |
| MP.JL.DODW11INT.089 | WN11-CC-000200 | Enumerate administrator accounts on elevation is set to Disabled | Medium |
| MP.JL.DODW11INT.090 | WN11-CC-000205 | Allow Telemetry is set to Security or Basic | Medium |
| MP.JL.DODW11INT.091 | WN11-CC-000206 | DO Download Mode is set to any mode except HTTP blended with Internet peering | Low |
| MP.JL.DODW11INT.092 | WN11-CC-000210 | Configure Windows Defender SmartScreen is set to Enabled | Medium |
| MP.JL.DODW11INT.093 | WN11-CC-000215 | Turn off Data Execution Prevention for Explorer is set to Disabled | Medium |
| MP.JL.DODW11INT.094 | WN11-CC-000220 | Turn off heap termination on corruption is set to Disabled | Low |
| MP.JL.DODW11INT.095 | WN11-CC-000225 | Turn off shell protocol protected mode is set to Disabled | Medium |
| MP.JL.DODW11INT.096 | WN11-CC-000252 | Allow Game DVR is set to Block | Medium |
| MP.JL.DODW11INT.097 | WN11-CC-000255 | Require Security Device is set to true | Medium |
| MP.JL.DODW11INT.098 | WN11-CC-000260 | Minimum PIN Length is at least 6 | Medium |
| MP.JL.DODW11INT.099 | WN11-CC-000270 | Do not allow passwords to be saved is set to Enabled | Medium |
| MP.JL.DODW11INT.100 | WN11-CC-000275 | Do not allow drive redirection is set to Enabled | Medium |
| MP.JL.DODW11INT.101 | WN11-CC-000280 | Always prompt for password upon connection is set to Enabled | Medium |
| MP.JL.DODW11INT.102 | WN11-CC-000285 | Require secure RPC communication is set to Enabled | Medium |
| MP.JL.DODW11INT.103 | WN11-CC-000290 | Set client connection encryption level: Encryption Level is set to Enabled: High Level | Medium |
| MP.JL.DODW11INT.104 | WN11-CC-000295 | Prevent downloading of enclosures is set to Enabled | Medium |
| MP.JL.DODW11INT.105 | WN11-CC-000305 | Allow Indexing Encrypted Stores Or Items is set to Block | Medium |
| MP.JL.DODW11INT.106 | WN11-CC-000310 | MSI Allow User Control Over Install is set to Disabled | Medium |
| MP.JL.DODW11INT.107 | WN11-CC-000315 | MSI Always Install With Elevated Privileges is set to Disabled | High |
| MP.JL.DODW11INT.108 | WN11-CC-000320 | Prevent Internet Explorer security prompt for Windows Installer scripts is set to Disabled | Medium |
| MP.JL.DODW11INT.109 | WN11-CC-000325 | Sign-in and lock last interactive user automatically after a restart is set to Disabled | Medium |
| MP.JL.DODW11INT.110 | WN11-CC-000326 | Turn on PowerShell Script Block Logging is set to Enabled | Medium |
| MP.JL.DODW11INT.111 | WN11-CC-000330 | Allow Basic authentication (WinRM Client) is set to Disabled | High |
| MP.JL.DODW11INT.112 | WN11-CC-000335 | Allow unencrypted traffic (WinRM Client) is set to Disabled | Medium |
| MP.JL.DODW11INT.113 | WN11-CC-000345 | Allow Basic authentication (WinRM Service) is set to Disabled | High |
| MP.JL.DODW11INT.114 | WN11-CC-000350 | Allow unencrypted traffic (WinRM Service) is set to Disabled | Medium |
| MP.JL.DODW11INT.115 | WN11-CC-000355 | Disallow WinRM from storing RunAs credentials is set to Enabled | Medium |
| MP.JL.DODW11INT.116 | WN11-CC-000360 | Disallow Digest authentication is set to Enabled | Medium |
| MP.JL.DODW11INT.117 | WN11-CC-000365 | Let Apps Activate With Voice Above Lock is set to Force deny. Windows apps cannot be activated by voice while the screen is locked, and users cannot change it. | Medium |
| MP.JL.DODW11INT.118 | WN11-CC-000370 | Turn on convenience PIN sign-in is set to Disabled | Medium |
| MP.JL.DODW11INT.119 | WN11-CC-000385 | Allow Windows Ink Workspace is set to Disabled or On but not above lock | Medium |
| MP.JL.DODW11INT.120 | WN11-CC-000390 | Allow Windows Spotlight (User): Allow Third Party Suggestions In Windows Spotlight (User) is set to Allow: Block | Low |
| MP.JL.DODW11INT.121 | WN11-CC-000391 | Disable Internet Explorer 11 as a standalone browser is set to Enabled | Medium |
| MP.JL.DODW11INT.122 | WN11-EP-000310 | Device Enumeration Policy is set to Block all (Most restrictive) | Medium |
| MP.JL.DODW11INT.123 | WN11-SO-000010 | Accounts Enable Guest Account Status is set to Disable | Medium |
| MP.JL.DODW11INT.124 | WN11-SO-000015 | Accounts Limit Local Account Use Of Blank Passwords To Console Logon Only is set to Enabled | Medium |
| MP.JL.DODW11INT.125 | WN11-SO-000020 | Accounts Rename Administrator Account is not set to Administrator | Medium |
| MP.JL.DODW11INT.126 | WN11-SO-000025 | Accounts Rename Guest Account is not set to Guest | Medium |
| MP.JL.DODW11INT.127 | WN11-SO-000035 | Domain Member Digitally Encrypt Or Sign Secure Channel Data Always is set to 1 | Medium |
| MP.JL.DODW11INT.128 | WN11-SO-000070 | Interactive Logon Machine Inactivity Limit is set to 1 to 900 | Medium |
| MP.JL.DODW11INT.129 | WN11-SO-000095 | Interactive Logon Smart Card Removal Behavior is set to Lock Workstation or Force Logoff | Medium |
| MP.JL.DODW11INT.130 | WN11-SO-000100 | Microsoft Network Client Digitally Sign Communications Always is set to Enable | Medium |
| MP.JL.DODW11INT.131 | WN11-SO-000110 | Microsoft Network Client Send Unencrypted Password To Third Party SMB Servers is set to Disable | Medium |
| MP.JL.DODW11INT.132 | WN11-SO-000120 | Microsoft Network Server Digitally Sign Communications Always is set to Enable | Medium |
| MP.JL.DODW11INT.133 | WN11-SO-000145 | Network Access Do Not Allow Anonymous Enumeration Of SAM Accounts is set to Enabled | High |
| MP.JL.DODW11INT.134 | WN11-SO-000150 | Network Access Do Not Allow Anonymous Enumeration Of Sam Accounts And Shares is set to Enabled | High |
| MP.JL.DODW11INT.135 | WN11-SO-000165 | Network Access Restrict Anonymous Access To Named Pipes And Shares is set to Enable | High |
| MP.JL.DODW11INT.136 | WN11-SO-000185 | Network Security Allow PKU2U Authentication Requests is set to Block | Medium |
| MP.JL.DODW11INT.137 | WN11-SO-000195 | Network Security Do Not Store LAN Manager Hash Value On Next Password Change is set to Enable | High |
| MP.JL.DODW11INT.138 | WN11-SO-000205 | Network Security LAN Manager Authentication Level is set to Send LM and NTLMv2 responses only. Refuse LM and NTLM | High |
| MP.JL.DODW11INT.139 | WN11-SO-000215 | Network Security Minimum Session Security For NTLMSSP Based Clients is set to Require NTLM and 128-bit encryption | Medium |
| MP.JL.DODW11INT.140 | WN11-SO-000220 | Network Security Minimum Session Security For NTLMSSP Based Servers is set to Require NTLM and 128-bit encryption | Medium |
| MP.JL.DODW11INT.141 | WN11-SO-000230 | Allow Fips Algorithm Policy is set to Allow | Medium |
| MP.JL.DODW11INT.142 | WN11-SO-000245 | User Account Control Use Admin Approval Mode is set to Enable | Medium |
| MP.JL.DODW11INT.143 | WN11-SO-000250 | User Account Control Behavior Of The Elevation Prompt For Administrators is set to Prompt for consent on the secure desktop | Medium |
| MP.JL.DODW11INT.144 | WN11-SO-000255 | User Account Control Behavior Of The Elevation Prompt For Standard Users is set to Automatically deny elevation requests | Medium |
| MP.JL.DODW11INT.145 | WN11-SO-000260 | User Account Control Detect Application Installations And Prompt For Elevation is set to Enable | Medium |
| MP.JL.DODW11INT.146 | WN11-SO-000265 | User Account Control Only Elevate UI Access Applications That Are Installed In Secure Locations is set to Enabled: Application runs with UIAccess integrity only if it resides in secure location. | Medium |
| MP.JL.DODW11INT.147 | WN11-SO-000270 | User Account Control Run All Administrators In Admin Approval Mode is set to Enabled | Medium |
| MP.JL.DODW11INT.148 | WN11-SO-000275 | User Account Control Virtualize File And Registry Write Failures To Per User Locations is set to Enabled | Medium |
| MP.JL.DODW11INT.149 | WN11-UC-000015 | Turn off toast notifications on the lock screen (User) is set to Enabled | Low |
| MP.JL.DODW11INT.150 | WN11-UC-000020 | Do not preserve zone information in file attachments (User) is set to Disabled | Medium |
| MP.JL.DODW11INT.151 | WN11-UR-000005 | Access Credential Manager As Trusted Caller is set to No One | Medium |
| MP.JL.DODW11INT.152 | WN11-UR-000010 | Access From Network is set to Administrators, Remote Desktop Users | Medium |
| MP.JL.DODW11INT.153 | WN11-UR-000015 | Act As Part Of The Operating System is set to No One | High |
| MP.JL.DODW11INT.154 | WN11-UR-000025 | Allow Local Log On is set to Administrators, Users | Medium |
| MP.JL.DODW11INT.155 | WN11-UR-000030 | Backup Files And Directories is set to Administrators | Medium |
| MP.JL.DODW11INT.156 | WN11-UR-000035 | Change System Time is set to Administrators, LOCAL SERVICE | Medium |
| MP.JL.DODW11INT.157 | WN11-UR-000040 | Create Page File is set to Administrators | Medium |
| MP.JL.DODW11INT.158 | WN11-UR-000045 | Create Token is set to No One | High |
| MP.JL.DODW11INT.159 | WN11-UR-000050 | Create Global Objects is set to Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE | Medium |
| MP.JL.DODW11INT.160 | WN11-UR-000055 | Create Permanent Shared Objects is set to No One | Medium |
| MP.JL.DODW11INT.161 | WN11-UR-000060 | Create Symbolic Links is set to Administrators | Medium |
| MP.JL.DODW11INT.162 | WN11-UR-000065 | Debug Programs is set to Administrators | High |
| MP.JL.DODW11INT.163 | WN11-UR-000070 | Deny Access From Network includes Guests | Medium |
| MP.JL.DODW11INT.164 | WN11-UR-000085 | Deny Local Log On includes Guests | Medium |
| MP.JL.DODW11INT.165 | WN11-UR-000090 | Deny Remote Desktop Services Log On includes Guests | Medium |
| MP.JL.DODW11INT.166 | WN11-UR-000095 | Enable Delegation is set to No One | Medium |
| MP.JL.DODW11INT.167 | WN11-UR-000100 | Remote Shutdown is set to Administrators | Medium |
| MP.JL.DODW11INT.168 | WN11-UR-000110 | Impersonate Client is set to SERVICE, NETWORK SERVICE, LOCAL SERVICE, Administrators | Medium |
| MP.JL.DODW11INT.169 | WN11-UR-000120 | Load Unload Device Drivers is set to Administrators | Medium |
| MP.JL.DODW11INT.170 | WN11-UR-000125 | Lock Memory is set to No One | Medium |
| MP.JL.DODW11INT.171 | WN11-UR-000130 | Manage Auditing And Security Log is set to Administrators | Medium |
| MP.JL.DODW11INT.172 | WN11-UR-000140 | Modify Firmware Environment is set to Administrators | Medium |
| MP.JL.DODW11INT.173 | WN11-UR-000145 | Manage Volume is set to Administrators | Medium |
| MP.JL.DODW11INT.174 | WN11-UR-000150 | Profile Single Process is set to Administrators | Medium |
| MP.JL.DODW11INT.175 | WN11-UR-000160 | Restore Files And Directories is set to Administrators | Medium |
| MP.JL.DODW11INT.176 | WN11-UR-000165 | Take Ownership is set to Administrators | Medium |
| MP.JL.DODW11INT.177 | WN11-SO-000167 | Network Access Restrict Clients Allowed To Make Remote Calls To SAM is set to O:BAG:BAD:(A;;RC;;;BA) | Medium |
