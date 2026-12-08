# Microsoft Security Baseline for Windows 10 and later - 26H2

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [Microsoft Security Baseline for Windows 10 and later - 26H2](https://learn.microsoft.com/en-us/intune/device-security/security-baselines/ref-windows-mdm-settings?pivots=mdm-26h2) v1.0. One test per setting; tests are numbered in the order they were added (MP.JL.MSFTW11INT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/msft-win11-intune
    Connect-Maester
    Invoke-Maester -Pack JL.MSFTW11INT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./msft-win11-intune | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/msft-win11int.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## msft-win11-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.MSFTW11INT.001 | ExperienceAndPrivacy.1 | Prevent enabling lock screen camera is set to Enabled | Medium |
| MP.JL.MSFTW11INT.002 | ExperienceAndPrivacy.2 | Prevent enabling lock screen slide show is set to Enabled | Medium |
| MP.JL.MSFTW11INT.003 | LocalSecurity.1 | Apply UAC restrictions to local accounts on network logons is set to Enabled | Medium |
| MP.JL.MSFTW11INT.004 | LocalSecurity.2 | Configure SMB v1 client driver is set to Enabled | Medium |
| MP.JL.MSFTW11INT.005 | LocalSecurity.3 | Configure SMB v1 client driver: Configure MrxSmb10 driver is set to Enabled: Disable driver (recommended) | Medium |
| MP.JL.MSFTW11INT.006 | LocalSecurity.4 | Configure SMB v1 server is set to Disabled | Medium |
| MP.JL.MSFTW11INT.007 | LocalSecurity.5 | Enable Structured Exception Handling Overwrite Protection (SEHOP) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.008 | LocalSecurity.6 | MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.009 | LocalSecurity.7 | MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing): DisableIPSourceRoutingIPv6 is set to Enabled: Highest protection, source routing is completely disabled | Medium |
| MP.JL.MSFTW11INT.010 | LocalSecurity.8 | MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.011 | LocalSecurity.9 | MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing): DisableIPSourceRouting is set to Enabled: Highest protection, source routing is completely disabled | Medium |
| MP.JL.MSFTW11INT.012 | LocalSecurity.10 | MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes is set to Disabled | Medium |
| MP.JL.MSFTW11INT.013 | LocalSecurity.11 | MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers is set to Enabled | Medium |
| MP.JL.MSFTW11INT.014 | NetworkSecurity.1 | Turn off multicast name resolution is set to Enabled | Medium |
| MP.JL.MSFTW11INT.015 | NetworkSecurity.2 | Prohibit use of Internet Connection Sharing on your DNS domain network is set to Enabled | Medium |
| MP.JL.MSFTW11INT.016 | NetworkSecurity.3 | Hardened UNC Paths is set to Enabled | Medium |
| MP.JL.MSFTW11INT.017 | NetworkSecurity.4 | Hardened UNC Paths: Value is set to Enabled: RequireMutualAuthentication=1,RequireIntegrity=1 | Medium |
| MP.JL.MSFTW11INT.018 | NetworkSecurity.5 | Hardened UNC Paths: Name is set to Enabled: \\*\SYSVOL, \\*\NETLOGON | Medium |
| MP.JL.MSFTW11INT.019 | NetworkSecurity.6 | Prohibit connection to non-domain networks when connected to domain authenticated network is set to Enabled | Medium |
| MP.JL.MSFTW11INT.020 | ApplicationsAndDevices.1 | Configure Redirection Guard is set to Enabled | Medium |
| MP.JL.MSFTW11INT.021 | ApplicationsAndDevices.2 | Configure Redirection Guard: Redirection Guard Options is set to Enabled: Redirection Guard Enabled | Medium |
| MP.JL.MSFTW11INT.022 | ApplicationsAndDevices.3 | Configure RPC connection settings is set to Enabled | Medium |
| MP.JL.MSFTW11INT.023 | ApplicationsAndDevices.4 | Configure RPC connection settings: Use authentication for outgoing RPC connections is set to Enabled: Default | Medium |
| MP.JL.MSFTW11INT.024 | ApplicationsAndDevices.5 | Configure RPC connection settings: Protocol to use for outgoing RPC connections is set to Enabled: RPC over TCP | Medium |
| MP.JL.MSFTW11INT.025 | ApplicationsAndDevices.6 | Configure RPC listener settings is set to Enabled | Medium |
| MP.JL.MSFTW11INT.026 | ApplicationsAndDevices.7 | Configure RPC listener settings: Protocols to allow for incoming RPC connections is set to Enabled: RPC over TCP | Medium |
| MP.JL.MSFTW11INT.027 | ApplicationsAndDevices.8 | Configure RPC listener settings: Authentication protocol to use for incoming RPC connections is set to Enabled: Negotiate | Medium |
| MP.JL.MSFTW11INT.028 | ApplicationsAndDevices.9 | Configure RPC over TCP port is set to Enabled | Medium |
| MP.JL.MSFTW11INT.029 | ApplicationsAndDevices.10 | Configure RPC over TCP port: RPC over TCP port is set to Enabled: 0 | Medium |
| MP.JL.MSFTW11INT.030 | ApplicationsAndDevices.11 | Limits print driver installation to Administrators is set to Enabled | Medium |
| MP.JL.MSFTW11INT.031 | ApplicationsAndDevices.12 | Manage processing of Queue-specific files is set to Enabled | Medium |
| MP.JL.MSFTW11INT.032 | ApplicationsAndDevices.13 | Manage processing of Queue-specific files: Manage processing of Queue-Specific files is set to Enabled: Limit Queue-specific files to Color profiles | Medium |
| MP.JL.MSFTW11INT.033 | ExperienceAndPrivacy.3 | Turn off toast notifications on the lock screen (User) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.034 | AuditingAndLogging.1 | Include command line in process creation events is set to Enabled | Medium |
| MP.JL.MSFTW11INT.035 | IdentityAndSignIn.1 | Encryption Oracle Remediation is set to Enabled | Medium |
| MP.JL.MSFTW11INT.036 | IdentityAndSignIn.2 | Encryption Oracle Remediation: Protection Level is set to Enabled: Force Updated Clients | Medium |
| MP.JL.MSFTW11INT.037 | IdentityAndSignIn.3 | Remote host allows delegation of non-exportable credentials is set to Enabled | Medium |
| MP.JL.MSFTW11INT.038 | DeviceControl.1 | Prevent installation of devices using drivers that match these device setup classes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.039 | DeviceControl.2 | Prevent installation of devices using drivers that match these device setup classes: Prevented Classes is set to Enabled: {d48179be-ec20-11d1-b6b8-00c04fa372a7} | Medium |
| MP.JL.MSFTW11INT.040 | DeviceControl.3 | Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed. is set to Enabled: True | Medium |
| MP.JL.MSFTW11INT.041 | DeviceProtection.1 | Boot-Start Driver Initialization Policy is set to Enabled | Medium |
| MP.JL.MSFTW11INT.042 | DeviceProtection.2 | Boot-Start Driver Initialization Policy: Choose the boot-start drivers that can be initialized is set to Enabled: Good, unknown and bad but critical | Medium |
| MP.JL.MSFTW11INT.043 | WindowsSystem.1 | Configure registry policy processing is set to Enabled | Medium |
| MP.JL.MSFTW11INT.044 | WindowsSystem.2 | Configure registry policy processing: Do not apply during periodic background processing is set to Enabled: False | Medium |
| MP.JL.MSFTW11INT.045 | WindowsSystem.3 | Configure registry policy processing: Process even if the Group Policy objects have not changed is set to Enabled: True | Medium |
| MP.JL.MSFTW11INT.046 | WindowsSystem.4 | Turn off downloading of print drivers over HTTP is set to Enabled | Medium |
| MP.JL.MSFTW11INT.047 | WindowsSystem.5 | Turn off Internet download for Web publishing and online ordering wizards is set to Enabled | Medium |
| MP.JL.MSFTW11INT.048 | IdentityAndSignIn.4 | Allow Custom SSPs and APs to be loaded into LSASS is set to Disabled | Medium |
| MP.JL.MSFTW11INT.049 | WindowsSystem.6 | Allow standby states (S1-S3) when sleeping (on battery) is set to Disabled | Medium |
| MP.JL.MSFTW11INT.050 | WindowsSystem.7 | Allow standby states (S1-S3) when sleeping (plugged in) is set to Disabled | Medium |
| MP.JL.MSFTW11INT.051 | WindowsSystem.8 | Require a password when a computer wakes (on battery) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.052 | WindowsSystem.9 | Require a password when a computer wakes (plugged in) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.053 | RemoteAccess.1 | Configure Solicited Remote Assistance is set to Disabled | Medium |
| MP.JL.MSFTW11INT.054 | RemoteAccess.2 | Restrict Unauthenticated RPC clients is set to Enabled | Medium |
| MP.JL.MSFTW11INT.055 | RemoteAccess.3 | Restrict Unauthenticated RPC clients: RPC Runtime Unauthenticated Client Restriction to Apply is set to Enabled: Authenticated | Medium |
| MP.JL.MSFTW11INT.056 | ApplicationsAndDevices.14 | Allow Microsoft accounts to be optional is set to Enabled | Medium |
| MP.JL.MSFTW11INT.057 | ApplicationsAndDevices.15 | Disallow Autoplay for non-volume devices is set to Enabled | Medium |
| MP.JL.MSFTW11INT.058 | ApplicationsAndDevices.16 | Set the default behavior for AutoRun is set to Enabled | Medium |
| MP.JL.MSFTW11INT.059 | ApplicationsAndDevices.17 | Set the default behavior for AutoRun: Default AutoRun Behavior is set to Enabled: Do not execute any autorun commands | Medium |
| MP.JL.MSFTW11INT.060 | ApplicationsAndDevices.18 | Turn off Autoplay is set to Enabled | Medium |
| MP.JL.MSFTW11INT.061 | ApplicationsAndDevices.19 | Turn off Autoplay: Turn off Autoplay on is set to Enabled: All drives | Medium |
| MP.JL.MSFTW11INT.062 | BitLocker.1 | Deny write access to fixed drives not protected by BitLocker is set to Disabled | Medium |
| MP.JL.MSFTW11INT.063 | BitLocker.2 | Deny write access to removable drives not protected by BitLocker is set to Enabled | Medium |
| MP.JL.MSFTW11INT.064 | BitLocker.3 | Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization is set to Enabled: False | Medium |
| MP.JL.MSFTW11INT.065 | IdentityAndSignIn.5 | Enumerate administrator accounts on elevation is set to Disabled | Medium |
| MP.JL.MSFTW11INT.066 | AuditingAndLogging.2 | Specify the maximum log file size (KB) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.067 | AuditingAndLogging.3 | Specify the maximum log file size (KB): Maximum Log Size (KB) is set to Enabled: 32768 | Medium |
| MP.JL.MSFTW11INT.068 | AuditingAndLogging.4 | Specify the maximum log file size (KB) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.069 | AuditingAndLogging.5 | Specify the maximum log file size (KB): Maximum Log Size (KB) is set to Enabled: 196608 | Medium |
| MP.JL.MSFTW11INT.070 | AuditingAndLogging.6 | Specify the maximum log file size (KB) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.071 | AuditingAndLogging.7 | Specify the maximum log file size (KB): Maximum Log Size (KB) is set to Enabled: 32768 | Medium |
| MP.JL.MSFTW11INT.072 | ApplicationsAndDevices.20 | Configure Windows Defender SmartScreen is set to Enabled | Medium |
| MP.JL.MSFTW11INT.073 | ApplicationsAndDevices.21 | Configure Windows Defender SmartScreen: Pick one of the following settings is set to Enabled: Warn and prevent bypass | Medium |
| MP.JL.MSFTW11INT.074 | ApplicationsAndDevices.22 | Turn off Data Execution Prevention for Explorer is set to Disabled | Medium |
| MP.JL.MSFTW11INT.075 | ApplicationsAndDevices.23 | Turn off heap termination on corruption is set to Disabled | Medium |
| MP.JL.MSFTW11INT.076 | InternetExplorer.1 | Allow software to run or install even if the signature is invalid is set to Disabled | Medium |
| MP.JL.MSFTW11INT.077 | InternetExplorer.2 | Check for server certificate revocation is set to Enabled | Medium |
| MP.JL.MSFTW11INT.078 | InternetExplorer.3 | Check for signatures on downloaded programs is set to Enabled | Medium |
| MP.JL.MSFTW11INT.079 | InternetExplorer.4 | Do not allow ActiveX controls to run in Protected Mode when Enhanced Protected Mode is enabled is set to Enabled | Medium |
| MP.JL.MSFTW11INT.080 | InternetExplorer.5 | Turn off encryption support is set to Enabled | Medium |
| MP.JL.MSFTW11INT.081 | InternetExplorer.6 | Turn off encryption support: Secure Protocol combinations is set to Enabled: Use TLS 1.2 and TLS 1.3 | Medium |
| MP.JL.MSFTW11INT.082 | InternetExplorer.7 | Turn on 64-bit tab processes when running in Enhanced Protected Mode on 64-bit versions of Windows is set to Enabled | Medium |
| MP.JL.MSFTW11INT.083 | InternetExplorer.8 | Turn on Enhanced Protected Mode is set to Enabled | Medium |
| MP.JL.MSFTW11INT.084 | InternetExplorer.9 | Access data sources across domains is set to Enabled | Medium |
| MP.JL.MSFTW11INT.085 | InternetExplorer.10 | Access data sources across domains: Access data sources across domains is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.086 | InternetExplorer.11 | Allow cut, copy or paste operations from the clipboard via script is set to Enabled | Medium |
| MP.JL.MSFTW11INT.087 | InternetExplorer.12 | Allow cut, copy or paste operations from the clipboard via script: Allow paste operations via script is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.088 | InternetExplorer.13 | Allow drag and drop or copy and paste files is set to Enabled | Medium |
| MP.JL.MSFTW11INT.089 | InternetExplorer.14 | Allow drag and drop or copy and paste files: Allow drag and drop or copy and paste files is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.090 | InternetExplorer.15 | Allow loading of XAML files is set to Enabled | Medium |
| MP.JL.MSFTW11INT.091 | InternetExplorer.16 | Allow loading of XAML files: XAML Files is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.092 | InternetExplorer.17 | Allow only approved domains to use ActiveX controls without prompt is set to Enabled | Medium |
| MP.JL.MSFTW11INT.093 | InternetExplorer.18 | Allow only approved domains to use ActiveX controls without prompt: Only allow approved domains to use ActiveX controls without prompt is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.094 | InternetExplorer.19 | Allow only approved domains to use the TDC ActiveX control is set to Enabled | Medium |
| MP.JL.MSFTW11INT.095 | InternetExplorer.20 | Allow only approved domains to use the TDC ActiveX control: Only allow approved domains to use the TDC ActiveX control is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.096 | InternetExplorer.21 | Allow script-initiated windows without size or position constraints is set to Enabled | Medium |
| MP.JL.MSFTW11INT.097 | InternetExplorer.22 | Allow script-initiated windows without size or position constraints: Allow script-initiated windows without size or position constraints is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.098 | InternetExplorer.23 | Allow scripting of Internet Explorer WebBrowser controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.099 | InternetExplorer.24 | Allow scripting of Internet Explorer WebBrowser controls: Internet Explorer web browser control is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.100 | InternetExplorer.25 | Allow scriptlets is set to Enabled | Medium |
| MP.JL.MSFTW11INT.101 | InternetExplorer.26 | Allow scriptlets: Scriptlets is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.102 | InternetExplorer.27 | Allow updates to status bar via script is set to Enabled | Medium |
| MP.JL.MSFTW11INT.103 | InternetExplorer.28 | Allow updates to status bar via script: Status bar updates via script is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.104 | InternetExplorer.29 | Allow VBScript to run in Internet Explorer is set to Enabled | Medium |
| MP.JL.MSFTW11INT.105 | InternetExplorer.30 | Allow VBScript to run in Internet Explorer: Allow VBScript to run in Internet Explorer is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.106 | InternetExplorer.31 | Automatic prompting for file downloads is set to Enabled | Medium |
| MP.JL.MSFTW11INT.107 | InternetExplorer.32 | Automatic prompting for file downloads: Automatic prompting for file downloads is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.108 | InternetExplorer.33 | Don't run antimalware programs against ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.109 | InternetExplorer.34 | Don't run antimalware programs against ActiveX controls: Don't run antimalware programs against ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.110 | InternetExplorer.35 | Download signed ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.111 | InternetExplorer.36 | Download signed ActiveX controls: Download signed ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.112 | InternetExplorer.37 | Download unsigned ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.113 | InternetExplorer.38 | Download unsigned ActiveX controls: Download unsigned ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.114 | InternetExplorer.39 | Enable dragging of content from different domains across windows is set to Enabled | Medium |
| MP.JL.MSFTW11INT.115 | InternetExplorer.40 | Enable dragging of content from different domains across windows: Enable dragging of content from different domains across windows is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.116 | InternetExplorer.41 | Enable dragging of content from different domains within a window is set to Enabled | Medium |
| MP.JL.MSFTW11INT.117 | InternetExplorer.42 | Enable dragging of content from different domains within a window: Enable dragging of content from different domains within a window is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.118 | InternetExplorer.43 | Include local path when user is uploading files to a server is set to Enabled | Medium |
| MP.JL.MSFTW11INT.119 | InternetExplorer.44 | Include local path when user is uploading files to a server: Include local directory path when uploading files to a server is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.120 | InternetExplorer.45 | Initialize and script ActiveX controls not marked as safe is set to Enabled | Medium |
| MP.JL.MSFTW11INT.121 | InternetExplorer.46 | Initialize and script ActiveX controls not marked as safe: Initialize and script ActiveX controls not marked as safe is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.122 | InternetExplorer.47 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.123 | InternetExplorer.48 | Java permissions: Java permissions is set to Enabled: Disable Java | Medium |
| MP.JL.MSFTW11INT.124 | InternetExplorer.49 | Launching applications and files in an IFRAME is set to Enabled | Medium |
| MP.JL.MSFTW11INT.125 | InternetExplorer.50 | Launching applications and files in an IFRAME: Launching applications and files in an IFRAME is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.126 | InternetExplorer.51 | Logon options is set to Enabled | Medium |
| MP.JL.MSFTW11INT.127 | InternetExplorer.52 | Logon options: Logon options is set to Enabled: Prompt for user name and password | Medium |
| MP.JL.MSFTW11INT.128 | InternetExplorer.53 | Navigate windows and frames across different domains is set to Enabled | Medium |
| MP.JL.MSFTW11INT.129 | InternetExplorer.54 | Navigate windows and frames across different domains: Navigate windows and frames across different domains is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.130 | InternetExplorer.55 | Run .NET Framework-reliant components not signed with Authenticode is set to Enabled | Medium |
| MP.JL.MSFTW11INT.131 | InternetExplorer.56 | Run .NET Framework-reliant components not signed with Authenticode: Run .NET Framework-reliant components not signed with Authenticode is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.132 | InternetExplorer.57 | Run .NET Framework-reliant components signed with Authenticode is set to Enabled | Medium |
| MP.JL.MSFTW11INT.133 | InternetExplorer.58 | Run .NET Framework-reliant components signed with Authenticode: Run .NET Framework-reliant components signed with Authenticode is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.134 | InternetExplorer.59 | Show security warning for potentially unsafe files is set to Enabled | Medium |
| MP.JL.MSFTW11INT.135 | InternetExplorer.60 | Show security warning for potentially unsafe files: Launching programs and unsafe files is set to Enabled: Prompt | Medium |
| MP.JL.MSFTW11INT.136 | InternetExplorer.61 | Turn on Cross-Site Scripting Filter is set to Enabled | Medium |
| MP.JL.MSFTW11INT.137 | InternetExplorer.62 | Turn on Cross-Site Scripting Filter: Turn on Cross-Site Scripting (XSS) Filter is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.138 | InternetExplorer.63 | Turn on Protected Mode is set to Enabled | Medium |
| MP.JL.MSFTW11INT.139 | InternetExplorer.64 | Turn on Protected Mode: Protected Mode is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.140 | InternetExplorer.65 | Turn on SmartScreen Filter scan is set to Enabled | Medium |
| MP.JL.MSFTW11INT.141 | InternetExplorer.66 | Turn on SmartScreen Filter scan: Use SmartScreen Filter is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.142 | InternetExplorer.67 | Use Pop-up Blocker is set to Enabled | Medium |
| MP.JL.MSFTW11INT.143 | InternetExplorer.68 | Use Pop-up Blocker: Use Pop-up Blocker is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.144 | InternetExplorer.69 | Userdata persistence is set to Enabled | Medium |
| MP.JL.MSFTW11INT.145 | InternetExplorer.70 | Userdata persistence: Userdata persistence is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.146 | InternetExplorer.71 | Web sites in less privileged Web content zones can navigate into this zone is set to Enabled | Medium |
| MP.JL.MSFTW11INT.147 | InternetExplorer.72 | Web sites in less privileged Web content zones can navigate into this zone: Web sites in less privileged Web content zones can navigate into this zone is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.148 | InternetExplorer.73 | Don't run antimalware programs against ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.149 | InternetExplorer.74 | Don't run antimalware programs against ActiveX controls: Don't run antimalware programs against ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.150 | InternetExplorer.75 | Initialize and script ActiveX controls not marked as safe is set to Enabled | Medium |
| MP.JL.MSFTW11INT.151 | InternetExplorer.76 | Initialize and script ActiveX controls not marked as safe: Initialize and script ActiveX controls not marked as safe is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.152 | InternetExplorer.77 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.153 | InternetExplorer.78 | Java permissions: Java permissions is set to Enabled: High safety | Medium |
| MP.JL.MSFTW11INT.154 | InternetExplorer.79 | Don't run antimalware programs against ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.155 | InternetExplorer.80 | Don't run antimalware programs against ActiveX controls: Don't run antimalware programs against ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.156 | InternetExplorer.81 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.157 | InternetExplorer.82 | Java permissions: Java permissions is set to Enabled: Disable Java | Medium |
| MP.JL.MSFTW11INT.158 | InternetExplorer.83 | Turn on SmartScreen Filter scan is set to Enabled | Medium |
| MP.JL.MSFTW11INT.159 | InternetExplorer.84 | Turn on SmartScreen Filter scan: Use SmartScreen Filter is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.160 | InternetExplorer.85 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.161 | InternetExplorer.86 | Java permissions: Java permissions is set to Enabled: Disable Java | Medium |
| MP.JL.MSFTW11INT.162 | InternetExplorer.87 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.163 | InternetExplorer.88 | Java permissions: Java permissions is set to Enabled: Disable Java | Medium |
| MP.JL.MSFTW11INT.164 | InternetExplorer.89 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.165 | InternetExplorer.90 | Java permissions: Java permissions is set to Enabled: Disable Java | Medium |
| MP.JL.MSFTW11INT.166 | InternetExplorer.91 | Turn on SmartScreen Filter scan is set to Enabled | Medium |
| MP.JL.MSFTW11INT.167 | InternetExplorer.92 | Turn on SmartScreen Filter scan: Use SmartScreen Filter is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.168 | InternetExplorer.93 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.169 | InternetExplorer.94 | Java permissions: Java permissions is set to Enabled: Disable Java | Medium |
| MP.JL.MSFTW11INT.170 | InternetExplorer.95 | Access data sources across domains is set to Enabled | Medium |
| MP.JL.MSFTW11INT.171 | InternetExplorer.96 | Access data sources across domains: Access data sources across domains is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.172 | InternetExplorer.97 | Allow active scripting is set to Enabled | Medium |
| MP.JL.MSFTW11INT.173 | InternetExplorer.98 | Allow active scripting: Allow active scripting is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.174 | InternetExplorer.99 | Allow binary and script behaviors is set to Enabled | Medium |
| MP.JL.MSFTW11INT.175 | InternetExplorer.100 | Allow binary and script behaviors: Allow Binary and Script Behaviors is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.176 | InternetExplorer.101 | Allow cut, copy or paste operations from the clipboard via script is set to Enabled | Medium |
| MP.JL.MSFTW11INT.177 | InternetExplorer.102 | Allow cut, copy or paste operations from the clipboard via script: Allow paste operations via script is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.178 | InternetExplorer.103 | Allow drag and drop or copy and paste files is set to Enabled | Medium |
| MP.JL.MSFTW11INT.179 | InternetExplorer.104 | Allow drag and drop or copy and paste files: Allow drag and drop or copy and paste files is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.180 | InternetExplorer.105 | Allow file downloads is set to Enabled | Medium |
| MP.JL.MSFTW11INT.181 | InternetExplorer.106 | Allow file downloads: Allow file downloads is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.182 | InternetExplorer.107 | Allow loading of XAML files is set to Enabled | Medium |
| MP.JL.MSFTW11INT.183 | InternetExplorer.108 | Allow loading of XAML files: XAML Files is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.184 | InternetExplorer.109 | Allow META REFRESH is set to Enabled | Medium |
| MP.JL.MSFTW11INT.185 | InternetExplorer.110 | Allow META REFRESH: Allow META REFRESH is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.186 | InternetExplorer.111 | Allow only approved domains to use ActiveX controls without prompt is set to Enabled | Medium |
| MP.JL.MSFTW11INT.187 | InternetExplorer.112 | Allow only approved domains to use ActiveX controls without prompt: Only allow approved domains to use ActiveX controls without prompt is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.188 | InternetExplorer.113 | Allow only approved domains to use the TDC ActiveX control is set to Enabled | Medium |
| MP.JL.MSFTW11INT.189 | InternetExplorer.114 | Allow only approved domains to use the TDC ActiveX control: Only allow approved domains to use the TDC ActiveX control is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.190 | InternetExplorer.115 | Allow script-initiated windows without size or position constraints is set to Enabled | Medium |
| MP.JL.MSFTW11INT.191 | InternetExplorer.116 | Allow script-initiated windows without size or position constraints: Allow script-initiated windows without size or position constraints is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.192 | InternetExplorer.117 | Allow scripting of Internet Explorer WebBrowser controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.193 | InternetExplorer.118 | Allow scripting of Internet Explorer WebBrowser controls: Internet Explorer web browser control is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.194 | InternetExplorer.119 | Allow scriptlets is set to Enabled | Medium |
| MP.JL.MSFTW11INT.195 | InternetExplorer.120 | Allow scriptlets: Scriptlets is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.196 | InternetExplorer.121 | Allow updates to status bar via script is set to Enabled | Medium |
| MP.JL.MSFTW11INT.197 | InternetExplorer.122 | Allow updates to status bar via script: Status bar updates via script is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.198 | InternetExplorer.123 | Allow VBScript to run in Internet Explorer is set to Enabled | Medium |
| MP.JL.MSFTW11INT.199 | InternetExplorer.124 | Allow VBScript to run in Internet Explorer: Allow VBScript to run in Internet Explorer is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.200 | InternetExplorer.125 | Automatic prompting for file downloads is set to Enabled | Medium |
| MP.JL.MSFTW11INT.201 | InternetExplorer.126 | Automatic prompting for file downloads: Automatic prompting for file downloads is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.202 | InternetExplorer.127 | Don't run antimalware programs against ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.203 | InternetExplorer.128 | Don't run antimalware programs against ActiveX controls: Don't run antimalware programs against ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.204 | InternetExplorer.129 | Download signed ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.205 | InternetExplorer.130 | Download signed ActiveX controls: Download signed ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.206 | InternetExplorer.131 | Download unsigned ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.207 | InternetExplorer.132 | Download unsigned ActiveX controls: Download unsigned ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.208 | InternetExplorer.133 | Enable dragging of content from different domains across windows is set to Enabled | Medium |
| MP.JL.MSFTW11INT.209 | InternetExplorer.134 | Enable dragging of content from different domains across windows: Enable dragging of content from different domains across windows is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.210 | InternetExplorer.135 | Enable dragging of content from different domains within a window is set to Enabled | Medium |
| MP.JL.MSFTW11INT.211 | InternetExplorer.136 | Enable dragging of content from different domains within a window: Enable dragging of content from different domains within a window is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.212 | InternetExplorer.137 | Include local path when user is uploading files to a server is set to Enabled | Medium |
| MP.JL.MSFTW11INT.213 | InternetExplorer.138 | Include local path when user is uploading files to a server: Include local directory path when uploading files to a server is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.214 | InternetExplorer.139 | Initialize and script ActiveX controls not marked as safe is set to Enabled | Medium |
| MP.JL.MSFTW11INT.215 | InternetExplorer.140 | Initialize and script ActiveX controls not marked as safe: Initialize and script ActiveX controls not marked as safe is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.216 | InternetExplorer.141 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.217 | InternetExplorer.142 | Java permissions: Java permissions is set to Enabled: Disable Java | Medium |
| MP.JL.MSFTW11INT.218 | InternetExplorer.143 | Launching applications and files in an IFRAME is set to Enabled | Medium |
| MP.JL.MSFTW11INT.219 | InternetExplorer.144 | Launching applications and files in an IFRAME: Launching applications and files in an IFRAME is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.220 | InternetExplorer.145 | Logon options is set to Enabled | Medium |
| MP.JL.MSFTW11INT.221 | InternetExplorer.146 | Logon options: Logon options is set to Enabled: Anonymous logon | Medium |
| MP.JL.MSFTW11INT.222 | InternetExplorer.147 | Navigate windows and frames across different domains is set to Enabled | Medium |
| MP.JL.MSFTW11INT.223 | InternetExplorer.148 | Navigate windows and frames across different domains: Navigate windows and frames across different domains is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.224 | InternetExplorer.149 | Run .NET Framework-reliant components not signed with Authenticode is set to Enabled | Medium |
| MP.JL.MSFTW11INT.225 | InternetExplorer.150 | Run .NET Framework-reliant components not signed with Authenticode: Run .NET Framework-reliant components not signed with Authenticode is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.226 | InternetExplorer.151 | Run .NET Framework-reliant components signed with Authenticode is set to Enabled | Medium |
| MP.JL.MSFTW11INT.227 | InternetExplorer.152 | Run .NET Framework-reliant components signed with Authenticode: Run .NET Framework-reliant components signed with Authenticode is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.228 | InternetExplorer.153 | Run ActiveX controls and plugins is set to Enabled | Medium |
| MP.JL.MSFTW11INT.229 | InternetExplorer.154 | Run ActiveX controls and plugins: Run ActiveX controls and plugins is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.230 | InternetExplorer.155 | Script ActiveX controls marked safe for scripting is set to Enabled | Medium |
| MP.JL.MSFTW11INT.231 | InternetExplorer.156 | Script ActiveX controls marked safe for scripting: Script ActiveX controls marked safe for scripting is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.232 | InternetExplorer.157 | Scripting of Java applets is set to Enabled | Medium |
| MP.JL.MSFTW11INT.233 | InternetExplorer.158 | Scripting of Java applets: Scripting of Java applets is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.234 | InternetExplorer.159 | Show security warning for potentially unsafe files is set to Enabled | Medium |
| MP.JL.MSFTW11INT.235 | InternetExplorer.160 | Show security warning for potentially unsafe files: Launching programs and unsafe files is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.236 | InternetExplorer.161 | Turn on Cross-Site Scripting Filter is set to Enabled | Medium |
| MP.JL.MSFTW11INT.237 | InternetExplorer.162 | Turn on Cross-Site Scripting Filter: Turn on Cross-Site Scripting (XSS) Filter is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.238 | InternetExplorer.163 | Turn on Protected Mode is set to Enabled | Medium |
| MP.JL.MSFTW11INT.239 | InternetExplorer.164 | Turn on Protected Mode: Protected Mode is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.240 | InternetExplorer.165 | Turn on SmartScreen Filter scan is set to Enabled | Medium |
| MP.JL.MSFTW11INT.241 | InternetExplorer.166 | Turn on SmartScreen Filter scan: Use SmartScreen Filter is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.242 | InternetExplorer.167 | Use Pop-up Blocker is set to Enabled | Medium |
| MP.JL.MSFTW11INT.243 | InternetExplorer.168 | Use Pop-up Blocker: Use Pop-up Blocker is set to Enabled: Enable | Medium |
| MP.JL.MSFTW11INT.244 | InternetExplorer.169 | Userdata persistence is set to Enabled | Medium |
| MP.JL.MSFTW11INT.245 | InternetExplorer.170 | Userdata persistence: Userdata persistence is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.246 | InternetExplorer.171 | Web sites in less privileged Web content zones can navigate into this zone is set to Enabled | Medium |
| MP.JL.MSFTW11INT.247 | InternetExplorer.172 | Web sites in less privileged Web content zones can navigate into this zone: Web sites in less privileged Web content zones can navigate into this zone is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.248 | InternetExplorer.173 | Don't run antimalware programs against ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.249 | InternetExplorer.174 | Don't run antimalware programs against ActiveX controls: Don't run antimalware programs against ActiveX controls is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.250 | InternetExplorer.175 | Initialize and script ActiveX controls not marked as safe is set to Enabled | Medium |
| MP.JL.MSFTW11INT.251 | InternetExplorer.176 | Initialize and script ActiveX controls not marked as safe: Initialize and script ActiveX controls not marked as safe is set to Enabled: Disable | Medium |
| MP.JL.MSFTW11INT.252 | InternetExplorer.177 | Java permissions is set to Enabled | Medium |
| MP.JL.MSFTW11INT.253 | InternetExplorer.178 | Java permissions: Java permissions is set to Enabled: High safety | Medium |
| MP.JL.MSFTW11INT.254 | InternetExplorer.179 | Intranet Sites: Include all network paths (UNCs) is set to Disabled | Medium |
| MP.JL.MSFTW11INT.255 | InternetExplorer.180 | Turn on certificate address mismatch warning is set to Enabled | Medium |
| MP.JL.MSFTW11INT.256 | InternetExplorer.181 | Prevent ignoring certificate errors is set to Enabled | Medium |
| MP.JL.MSFTW11INT.257 | InternetExplorer.182 | Remove "Run this time" button for outdated ActiveX controls in Internet Explorer is set to Enabled | Medium |
| MP.JL.MSFTW11INT.258 | InternetExplorer.183 | Turn off blocking of outdated ActiveX controls for Internet Explorer is set to Disabled | Medium |
| MP.JL.MSFTW11INT.259 | InternetExplorer.184 | Internet Explorer Processes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.260 | InternetExplorer.185 | Internet Explorer Processes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.261 | InternetExplorer.186 | Internet Explorer Processes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.262 | InternetExplorer.187 | Internet Explorer Processes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.263 | InternetExplorer.188 | Internet Explorer Processes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.264 | InternetExplorer.189 | Internet Explorer Processes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.265 | InternetExplorer.190 | Internet Explorer Processes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.266 | InternetExplorer.191 | Internet Explorer Processes is set to Enabled | Medium |
| MP.JL.MSFTW11INT.267 | InternetExplorer.192 | Allow fallback to SSL 3.0 (Internet Explorer) is set to Enabled | Medium |
| MP.JL.MSFTW11INT.268 | InternetExplorer.193 | Allow fallback to SSL 3.0 (Internet Explorer): Allow insecure fallback for is set to Enabled: No Sites | Medium |
| MP.JL.MSFTW11INT.269 | InternetExplorer.194 | Prevent bypassing SmartScreen Filter warnings is set to Enabled | Medium |
| MP.JL.MSFTW11INT.270 | InternetExplorer.195 | Prevent bypassing SmartScreen Filter warnings about files that are not commonly downloaded from the Internet is set to Enabled | Medium |
| MP.JL.MSFTW11INT.271 | InternetExplorer.196 | Prevent managing SmartScreen Filter is set to Enabled | Medium |
| MP.JL.MSFTW11INT.272 | InternetExplorer.197 | Prevent managing SmartScreen Filter: Select SmartScreen Filter mode is set to Enabled: On | Medium |
| MP.JL.MSFTW11INT.273 | InternetExplorer.198 | Prevent per-user installation of ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.274 | InternetExplorer.199 | Security Zones: Do not allow users to add/delete sites is set to Enabled | Medium |
| MP.JL.MSFTW11INT.275 | InternetExplorer.200 | Security Zones: Do not allow users to change policies is set to Enabled | Medium |
| MP.JL.MSFTW11INT.276 | InternetExplorer.201 | Security Zones: Use only machine settings is set to Enabled | Medium |
| MP.JL.MSFTW11INT.277 | InternetExplorer.202 | Specify use of ActiveX Installer Service for installation of ActiveX controls is set to Enabled | Medium |
| MP.JL.MSFTW11INT.278 | InternetExplorer.203 | Turn off Crash Detection is set to Enabled | Medium |
| MP.JL.MSFTW11INT.279 | InternetExplorer.204 | Turn off the Security Settings Check feature is set to Disabled | Medium |
| MP.JL.MSFTW11INT.280 | InternetExplorer.205 | Turn on the auto-complete feature for user names and passwords on forms (User) is set to Disabled | Medium |
| MP.JL.MSFTW11INT.281 | InternetExplorer.206 | Disable Internet Explorer 11 Launch Via COM Automation is set to Enabled | Medium |
| MP.JL.MSFTW11INT.282 | DefenderSecurity.1 | Configure the 'Block at First Sight' feature is set to Enabled | Medium |
| MP.JL.MSFTW11INT.283 | DefenderSecurity.2 | Turn on process scanning whenever real-time protection is enabled is set to Enabled | Medium |
| MP.JL.MSFTW11INT.284 | DefenderSecurity.3 | Turn off routine remediation is set to Disabled | Medium |
| MP.JL.MSFTW11INT.285 | RemoteAccess.4 | Do not allow passwords to be saved is set to Enabled | Medium |
| MP.JL.MSFTW11INT.286 | RemoteAccess.5 | Do not allow drive redirection is set to Enabled | Medium |
| MP.JL.MSFTW11INT.287 | RemoteAccess.6 | Always prompt for password upon connection is set to Enabled | Medium |
| MP.JL.MSFTW11INT.288 | RemoteAccess.7 | Require secure RPC communication is set to Enabled | Medium |
| MP.JL.MSFTW11INT.289 | RemoteAccess.8 | Set client connection encryption level is set to Enabled | Medium |
| MP.JL.MSFTW11INT.290 | RemoteAccess.9 | Set client connection encryption level: Encryption Level is set to Enabled: High Level | Medium |
| MP.JL.MSFTW11INT.291 | InternetExplorer.207 | Prevent downloading of enclosures is set to Enabled | Medium |
| MP.JL.MSFTW11INT.292 | IdentityAndSignIn.6 | Configure the transmission of the user's password in the content of MPR notifications sent by winlogon. is set to Disabled | Medium |
| MP.JL.MSFTW11INT.293 | IdentityAndSignIn.7 | Sign-in and lock last interactive user automatically after a restart is set to Disabled | Medium |
| MP.JL.MSFTW11INT.294 | AuditingAndLogging.8 | Turn on PowerShell Script Block Logging is set to Enabled | Medium |
| MP.JL.MSFTW11INT.295 | AuditingAndLogging.9 | Turn on PowerShell Script Block Logging: Log script block invocation start / stop events is set to Enabled: False | Medium |
| MP.JL.MSFTW11INT.296 | RemoteAccess.10 | Allow Basic authentication is set to Disabled | Medium |
| MP.JL.MSFTW11INT.297 | RemoteAccess.11 | Allow unencrypted traffic is set to Disabled | Medium |
| MP.JL.MSFTW11INT.298 | RemoteAccess.12 | Disallow Digest authentication is set to Enabled | Medium |
| MP.JL.MSFTW11INT.299 | RemoteAccess.13 | Allow Basic authentication is set to Disabled | Medium |
| MP.JL.MSFTW11INT.300 | RemoteAccess.14 | Allow unencrypted traffic is set to Disabled | Medium |
| MP.JL.MSFTW11INT.301 | RemoteAccess.15 | Disallow WinRM from storing RunAs credentials is set to Enabled | Medium |
| MP.JL.MSFTW11INT.302 | AuditingAndLogging.10 | Account Logon Audit Credential Validation is set to Success+ Failure | Medium |
| MP.JL.MSFTW11INT.303 | AuditingAndLogging.11 | Account Logon Logoff Audit Account Lockout is set to Failure | Medium |
| MP.JL.MSFTW11INT.304 | AuditingAndLogging.12 | Account Logon Logoff Audit Group Membership is set to Success | Medium |
| MP.JL.MSFTW11INT.305 | AuditingAndLogging.13 | Account Logon Logoff Audit Logon is set to Success+ Failure | Medium |
| MP.JL.MSFTW11INT.306 | AuditingAndLogging.14 | Audit Authentication Policy Change is set to Success | Medium |
| MP.JL.MSFTW11INT.307 | AuditingAndLogging.15 | Audit Changes to Audit Policy is set to Success | Medium |
| MP.JL.MSFTW11INT.308 | AuditingAndLogging.16 | Audit File Share Access is set to Success+Failure | Medium |
| MP.JL.MSFTW11INT.309 | AuditingAndLogging.17 | Audit Other Logon Logoff Events is set to Success+Failure | Medium |
| MP.JL.MSFTW11INT.310 | AuditingAndLogging.18 | Audit Security Group Management is set to Success | Medium |
| MP.JL.MSFTW11INT.311 | AuditingAndLogging.19 | Audit Security System Extension is set to Success | Medium |
| MP.JL.MSFTW11INT.312 | AuditingAndLogging.20 | Audit Special Logon is set to Success | Medium |
| MP.JL.MSFTW11INT.313 | AuditingAndLogging.21 | Audit User Account Management is set to Success+Failure | Medium |
| MP.JL.MSFTW11INT.314 | AuditingAndLogging.22 | Detailed Tracking Audit PNP Activity is set to Success | Medium |
| MP.JL.MSFTW11INT.315 | AuditingAndLogging.23 | Detailed Tracking Audit Process Creation is set to Success | Medium |
| MP.JL.MSFTW11INT.316 | AuditingAndLogging.24 | Object Access Audit Detailed File Share is set to Failure | Medium |
| MP.JL.MSFTW11INT.317 | AuditingAndLogging.25 | Object Access Audit Other Object Access Events is set to Success+ Failure | Medium |
| MP.JL.MSFTW11INT.318 | AuditingAndLogging.26 | Object Access Audit Removable Storage is set to Success+ Failure | Medium |
| MP.JL.MSFTW11INT.319 | AuditingAndLogging.27 | Policy Change Audit MPSSVC Rule Level Policy Change is set to Success+ Failure | Medium |
| MP.JL.MSFTW11INT.320 | AuditingAndLogging.28 | Policy Change Audit Other Policy Change Events is set to Failure | Medium |
| MP.JL.MSFTW11INT.321 | AuditingAndLogging.29 | Privilege Use Audit Sensitive Privilege Use is set to Success | Medium |
| MP.JL.MSFTW11INT.322 | AuditingAndLogging.30 | System Audit Other System Events is set to Success+ Failure | Medium |
| MP.JL.MSFTW11INT.323 | AuditingAndLogging.31 | System Audit Security State Change is set to Success | Medium |
| MP.JL.MSFTW11INT.324 | AuditingAndLogging.32 | System Audit System Integrity is set to Success+ Failure | Medium |
| MP.JL.MSFTW11INT.325 | Browser.1 | Allow Password Manager is set to Block | Medium |
| MP.JL.MSFTW11INT.326 | Browser.2 | Allow Smart Screen is set to Allow | Medium |
| MP.JL.MSFTW11INT.327 | Browser.3 | Prevent Cert Error Overrides is set to Enabled | Medium |
| MP.JL.MSFTW11INT.328 | Browser.4 | Prevent Smart Screen Prompt Override is set to Enabled | Medium |
| MP.JL.MSFTW11INT.329 | Browser.5 | Prevent Smart Screen Prompt Override For Files is set to Enabled | Medium |
| MP.JL.MSFTW11INT.330 | DeviceControl.4 | Allow Direct Memory Access is set to Block | Medium |
| MP.JL.MSFTW11INT.331 | MicrosoftDefenderAntivirus.1 | Allow Archive Scanning is set to Allowed. Scans the archive files. | Medium |
| MP.JL.MSFTW11INT.332 | MicrosoftDefenderAntivirus.2 | Allow Behavior Monitoring is set to Allowed. Turns on real-time behavior monitoring. | Medium |
| MP.JL.MSFTW11INT.333 | MicrosoftDefenderAntivirus.3 | Allow Cloud Protection is set to Allowed. Turns on Cloud Protection. | Medium |
| MP.JL.MSFTW11INT.334 | DeviceControl.5 | Allow Full Scan Removable Drive Scanning is set to Allowed. Scans removable drives. | Medium |
| MP.JL.MSFTW11INT.335 | MicrosoftDefenderAntivirus.4 | Allow On Access Protection is set to Allowed. | Medium |
| MP.JL.MSFTW11INT.336 | MicrosoftDefenderAntivirus.5 | Allow Realtime Monitoring is set to Allowed. Turns on and runs the real-time monitoring service. | Medium |
| MP.JL.MSFTW11INT.337 | MicrosoftDefenderAntivirus.6 | Allow scanning of all downloaded files and attachments is set to Allowed. | Medium |
| MP.JL.MSFTW11INT.338 | MicrosoftDefenderAntivirus.7 | Allow Script Scanning is set to Allowed. | Medium |
| MP.JL.MSFTW11INT.339 | AttackSurfaceReductionRules.1 | Block execution of potentially obfuscated scripts is set to Block | Medium |
| MP.JL.MSFTW11INT.340 | AttackSurfaceReductionRules.2 | Block Win32 API calls from Office macros is set to Block | Medium |
| MP.JL.MSFTW11INT.341 | AttackSurfaceReductionRules.3 | Block Office communication application from creating child processes is set to Block | Medium |
| MP.JL.MSFTW11INT.342 | AttackSurfaceReductionRules.4 | Block all Office applications from creating child processes is set to Block | Medium |
| MP.JL.MSFTW11INT.343 | AttackSurfaceReductionRules.5 | Block Adobe Reader from creating child processes is set to Block | Medium |
| MP.JL.MSFTW11INT.344 | AttackSurfaceReductionRules.6 | Block credential stealing from the Windows local security authority subsystem is set to Block | Medium |
| MP.JL.MSFTW11INT.345 | AttackSurfaceReductionRules.7 | Block JavaScript or VBScript from launching downloaded executable content is set to Block | Medium |
| MP.JL.MSFTW11INT.346 | AttackSurfaceReductionRules.8 | Block untrusted and unsigned processes that run from USB is set to Block | Medium |
| MP.JL.MSFTW11INT.347 | AttackSurfaceReductionRules.9 | Block process creations originating from PSExec and WMI commands is set to Audit | Medium |
| MP.JL.MSFTW11INT.348 | AttackSurfaceReductionRules.10 | Block Office applications from creating executable content is set to Block | Medium |
| MP.JL.MSFTW11INT.349 | AttackSurfaceReductionRules.11 | Block Office applications from injecting code into other processes is set to Block | Medium |
| MP.JL.MSFTW11INT.350 | AttackSurfaceReductionRules.12 | Block executable content from email client and webmail is set to Block | Medium |
| MP.JL.MSFTW11INT.351 | MicrosoftDefenderAntivirus.8 | Cloud Block Level is set to High | Medium |
| MP.JL.MSFTW11INT.352 | MicrosoftDefenderAntivirus.9 | Cloud Extended Timeout is set to 50 | Medium |
| MP.JL.MSFTW11INT.353 | MicrosoftDefenderAntivirus.10 | Disable Local Admin Merge is set to Disable Local Admin Merge | Medium |
| MP.JL.MSFTW11INT.354 | DefenderSecurity.4 | Enable Convert Warn To Block is set to Warn verdicts are converted to block | Medium |
| MP.JL.MSFTW11INT.355 | MicrosoftDefenderAntivirus.11 | Enable File Hash Computation is set to Enable | Medium |
| MP.JL.MSFTW11INT.356 | MicrosoftDefenderAntivirus.12 | Enable Network Protection is set to Enabled (block mode) | Medium |
| MP.JL.MSFTW11INT.357 | MicrosoftDefenderAntivirus.13 | Hide Exclusions From Local Admins is set to If you enable this setting, local admins will no longer be able to see the exclusion list in Windows Security App or via PowerShell. | Medium |
| MP.JL.MSFTW11INT.358 | MicrosoftDefenderAntivirus.14 | Oobe Enable Rtp And Sig Update is set to If you enable this setting, real-time protection and Security Intelligence Updates are enabled during OOBE. | Medium |
| MP.JL.MSFTW11INT.359 | DefenderSecurity.5 | Passive Remediation is set to PASSIVEREMEDIATIONFLAGSENSEAUTOREMEDIATION: Passive Remediation Sense AutoRemediation | Medium |
| MP.JL.MSFTW11INT.360 | MicrosoftDefenderAntivirus.15 | PUA Protection is set to PUA Protection on. Detected items are blocked. They will show in history along with other threats. | Medium |
| MP.JL.MSFTW11INT.361 | DefenderSecurity.6 | Quick Scan Include Exclusions is set to If you set this setting to 1, all files and directories that are excluded from real-time protection using contextual exclusions are scanned during a quick scan. | Medium |
| MP.JL.MSFTW11INT.362 | MicrosoftDefenderAntivirus.16 | Real Time Scan Direction is set to Monitor all files (bi-directional). | Medium |
| MP.JL.MSFTW11INT.363 | MicrosoftDefenderAntivirus.17 | Submit Samples Consent is set to Send all samples automatically. | Medium |
| MP.JL.MSFTW11INT.364 | DeviceProtection.3 | Configure System Guard Launch is set to Unmanaged Enables Secure Launch if supported by hardware | High |
| MP.JL.MSFTW11INT.365 | AccountProtection.1 | Credential Guard is set to (Enabled with UEFI lock) Turns on Credential Guard with UEFI lock. | High |
| MP.JL.MSFTW11INT.366 | DeviceProtection.4 | Enable Virtualization Based Security is set to enable virtualization based security. | High |
| MP.JL.MSFTW11INT.367 | DeviceProtection.5 | Machine Identity Isolation is set to (Disabled) Machine password is only LSASS-bound and stored in $MACHINE.ACC registry key. | Medium |
| MP.JL.MSFTW11INT.368 | DeviceProtection.6 | Require Platform Security Features is set to Turns on VBS with Secure Boot. | High |
| MP.JL.MSFTW11INT.369 | IdentityAndSignIn.8 | Device Password Enabled is set to Enabled | Medium |
| MP.JL.MSFTW11INT.370 | IdentityAndSignIn.9 | Device Password Enabled: Device Password History is set to Enabled: 24 | Medium |
| MP.JL.MSFTW11INT.371 | IdentityAndSignIn.10 | Device Password Enabled: Min Device Password Length is set to Enabled: 14 | Medium |
| MP.JL.MSFTW11INT.372 | DeviceControl.6 | Device Enumeration Policy is set to Block all (Most restrictive) | Medium |
| MP.JL.MSFTW11INT.373 | ExperienceAndPrivacy.4 | Allow Windows Spotlight (User) is set to Allow | Medium |
| MP.JL.MSFTW11INT.374 | ExperienceAndPrivacy.5 | Allow Windows Spotlight (User): Allow Windows Consumer Features is set to Allow: Block | Medium |
| MP.JL.MSFTW11INT.375 | ExperienceAndPrivacy.6 | Allow Windows Spotlight (User): Allow Third Party Suggestions In Windows Spotlight (User) is set to Allow: Block | Medium |
| MP.JL.MSFTW11INT.376 | WindowsFirewall.1 | Enable Domain Network Firewall is set to True | High |
| MP.JL.MSFTW11INT.377 | WindowsFirewall.2 | Enable Domain Network Firewall: Enable Log Dropped Packets is set to True: Enable Logging Of Dropped Packets | High |
| MP.JL.MSFTW11INT.378 | WindowsFirewall.3 | Enable Domain Network Firewall: Default Outbound Action is set to True: Allow | High |
| MP.JL.MSFTW11INT.379 | WindowsFirewall.4 | Enable Domain Network Firewall: Disable Inbound Notifications is set to True: True | High |
| MP.JL.MSFTW11INT.380 | WindowsFirewall.5 | Enable Domain Network Firewall: Log Max File Size is set to True: 16384 | High |
| MP.JL.MSFTW11INT.381 | WindowsFirewall.6 | Enable Domain Network Firewall: Default Inbound Action for Domain Profile is set to True: Block | High |
| MP.JL.MSFTW11INT.382 | WindowsFirewall.7 | Enable Domain Network Firewall: Enable Log Success Connections is set to True: Enable Logging Of Successful Connections | High |
| MP.JL.MSFTW11INT.383 | WindowsFirewall.8 | Enable Private Network Firewall is set to True | High |
| MP.JL.MSFTW11INT.384 | WindowsFirewall.9 | Enable Private Network Firewall: Log Max File Size is set to True: 16384 | High |
| MP.JL.MSFTW11INT.385 | WindowsFirewall.10 | Enable Private Network Firewall: Default Inbound Action for Private Profile is set to True: Block | High |
| MP.JL.MSFTW11INT.386 | WindowsFirewall.11 | Enable Private Network Firewall: Enable Log Success Connections is set to True: Enable Logging Of Successful Connections | High |
| MP.JL.MSFTW11INT.387 | WindowsFirewall.12 | Enable Private Network Firewall: Enable Log Dropped Packets is set to True: Enable Logging Of Dropped Packets | High |
| MP.JL.MSFTW11INT.388 | WindowsFirewall.13 | Enable Private Network Firewall: Disable Inbound Notifications is set to True: True | High |
| MP.JL.MSFTW11INT.389 | WindowsFirewall.14 | Enable Private Network Firewall: Default Outbound Action is set to True: Allow | High |
| MP.JL.MSFTW11INT.390 | WindowsFirewall.15 | Enable Public Network Firewall is set to True | High |
| MP.JL.MSFTW11INT.391 | WindowsFirewall.16 | Enable Public Network Firewall: Enable Log Dropped Packets is set to True: Enable Logging Of Dropped Packets | High |
| MP.JL.MSFTW11INT.392 | WindowsFirewall.17 | Enable Public Network Firewall: Log Max File Size is set to True: 16384 | High |
| MP.JL.MSFTW11INT.393 | WindowsFirewall.18 | Enable Public Network Firewall: Default Outbound Action is set to True: Allow | High |
| MP.JL.MSFTW11INT.394 | WindowsFirewall.19 | Enable Public Network Firewall: Disable Inbound Notifications is set to True: True | High |
| MP.JL.MSFTW11INT.395 | WindowsFirewall.20 | Enable Public Network Firewall: Allow Local Policy Merge is set to True: False | High |
| MP.JL.MSFTW11INT.396 | WindowsFirewall.21 | Enable Public Network Firewall: Default Inbound Action for Public Profile is set to True: Block | High |
| MP.JL.MSFTW11INT.397 | WindowsFirewall.22 | Enable Public Network Firewall: Enable Log Success Connections is set to True: Enable Logging Of Successful Connections | High |
| MP.JL.MSFTW11INT.398 | WindowsFirewall.23 | Enable Public Network Firewall: Allow Local Ipsec Policy Merge is set to True: False | High |
| MP.JL.MSFTW11INT.399 | IdentityAndSignIn.11 | PK Init Hash Algorithm Configuration is set to Enabled | Medium |
| MP.JL.MSFTW11INT.400 | IdentityAndSignIn.12 | PK Init Hash Algorithm Configuration: PK Init Hash Algorithm SHA256 is set to Enabled: Supported | Medium |
| MP.JL.MSFTW11INT.401 | IdentityAndSignIn.13 | PK Init Hash Algorithm Configuration: PK Init Hash Algorithm SHA384 is set to Enabled: Supported | Medium |
| MP.JL.MSFTW11INT.402 | IdentityAndSignIn.14 | PK Init Hash Algorithm Configuration: PK Init Hash Algorithm SHA512 is set to Enabled: Supported | Medium |
| MP.JL.MSFTW11INT.403 | IdentityAndSignIn.15 | PK Init Hash Algorithm Configuration: PK Init Hash Algorithm SHA1 is set to Enabled: Not Supported | Medium |
| MP.JL.MSFTW11INT.404 | NetworkSecurity.7 | Audit Client Does Not Support Encryption is set to Enabled | Medium |
| MP.JL.MSFTW11INT.405 | NetworkSecurity.8 | Audit Client Does Not Support Signing is set to Enabled | Medium |
| MP.JL.MSFTW11INT.406 | NetworkSecurity.9 | Audit Insecure Guest Logon is set to Enabled | Medium |
| MP.JL.MSFTW11INT.407 | NetworkSecurity.10 | Auth Rate Limiter Delay In Ms is set to 2000 | Medium |
| MP.JL.MSFTW11INT.408 | NetworkSecurity.11 | Enable Auth Rate Limiter is set to Enabled | Medium |
| MP.JL.MSFTW11INT.409 | NetworkSecurity.12 | Enable Mailslots is set to Disabled | Medium |
| MP.JL.MSFTW11INT.410 | NetworkSecurity.13 | Max Smb2 Dialect is set to SMB 3.1.1 | Medium |
| MP.JL.MSFTW11INT.411 | NetworkSecurity.14 | Min Smb2 Dialect is set to SMB 3.0.0 | Medium |
| MP.JL.MSFTW11INT.412 | NetworkSecurity.15 | Audit Insecure Guest Logon is set to Enabled | Medium |
| MP.JL.MSFTW11INT.413 | NetworkSecurity.16 | Audit Server Does Not Support Encryption is set to Enabled | Medium |
| MP.JL.MSFTW11INT.414 | NetworkSecurity.17 | Audit Server Does Not Support Signing is set to Enabled | Medium |
| MP.JL.MSFTW11INT.415 | NetworkSecurity.18 | Enable Insecure Guest Logons is set to Disabled | Medium |
| MP.JL.MSFTW11INT.416 | NetworkSecurity.19 | Enable Mailslots is set to Disabled | Medium |
| MP.JL.MSFTW11INT.417 | NetworkSecurity.20 | Max Smb2 Dialect is set to SMB 3.1.1 | Medium |
| MP.JL.MSFTW11INT.418 | NetworkSecurity.21 | Min Smb2 Dialect is set to SMB 3.0.0 | Medium |
| MP.JL.MSFTW11INT.419 | NetworkSecurity.22 | Require Encryption is set to Disabled | Medium |
| MP.JL.MSFTW11INT.420 | LocalAdminPasswordSolution.1 | Backup Directory is set to Backup the password to Microsoft Entra ID only | High |
| MP.JL.MSFTW11INT.421 | LocalSecurity.12 | Accounts Limit Local Account Use Of Blank Passwords To Console Logon Only is set to Enabled | Medium |
| MP.JL.MSFTW11INT.422 | LocalSecurity.13 | Interactive Logon Machine Inactivity Limit is set to 900 | Medium |
| MP.JL.MSFTW11INT.423 | LocalSecurity.14 | Interactive Logon Smart Card Removal Behavior is set to Lock Workstation | Medium |
| MP.JL.MSFTW11INT.424 | LocalSecurity.15 | Microsoft Network Client Digitally Sign Communications Always is set to Enable | Medium |
| MP.JL.MSFTW11INT.425 | LocalSecurity.16 | Microsoft Network Client Send Unencrypted Password To Third Party SMB Servers is set to Disable | Medium |
| MP.JL.MSFTW11INT.426 | LocalSecurity.17 | Microsoft Network Server Digitally Sign Communications Always is set to Enable | Medium |
| MP.JL.MSFTW11INT.427 | LocalSecurity.18 | Network Access Do Not Allow Anonymous Enumeration Of SAM Accounts is set to Enabled | Medium |
| MP.JL.MSFTW11INT.428 | LocalSecurity.19 | Network Access Do Not Allow Anonymous Enumeration Of Sam Accounts And Shares is set to Enabled | Medium |
| MP.JL.MSFTW11INT.429 | LocalSecurity.20 | Network Access Restrict Anonymous Access To Named Pipes And Shares is set to Enable | Medium |
| MP.JL.MSFTW11INT.430 | LocalSecurity.22 | Network Security Do Not Store LAN Manager Hash Value On Next Password Change is set to Enable | Medium |
| MP.JL.MSFTW11INT.431 | LocalSecurity.23 | Network Security LAN Manager Authentication Level is set to Send LM and NTLMv2 responses only. Refuse LM and NTLM | Medium |
| MP.JL.MSFTW11INT.432 | LocalSecurity.24 | Network Security Minimum Session Security For NTLMSSP Based Clients is set to Require NTLM and 128-bit encryption | Medium |
| MP.JL.MSFTW11INT.433 | LocalSecurity.25 | Network Security Minimum Session Security For NTLMSSP Based Servers is set to Require NTLM and 128-bit encryption | Medium |
| MP.JL.MSFTW11INT.434 | LocalSecurity.26 | User Account Control Behavior Of The Elevation Prompt For Administrators is set to Prompt for consent on the secure desktop | Medium |
| MP.JL.MSFTW11INT.435 | LocalSecurity.27 | User Account Control Behavior Of The Elevation Prompt For Standard Users is set to Automatically deny elevation requests | Medium |
| MP.JL.MSFTW11INT.436 | LocalSecurity.28 | User Account Control Detect Application Installations And Prompt For Elevation is set to Enable | Medium |
| MP.JL.MSFTW11INT.437 | LocalSecurity.29 | User Account Control Only Elevate UI Access Applications That Are Installed In Secure Locations is set to Enabled: Application runs with UIAccess integrity only if it resides in secure location. | Medium |
| MP.JL.MSFTW11INT.438 | LocalSecurity.30 | User Account Control Run All Administrators In Admin Approval Mode is set to Enabled | Medium |
| MP.JL.MSFTW11INT.439 | LocalSecurity.31 | User Account Control Use Admin Approval Mode is set to Enable | Medium |
| MP.JL.MSFTW11INT.440 | LocalSecurity.32 | User Account Control Virtualize File And Registry Write Failures To Per User Locations is set to Enabled | Medium |
| MP.JL.MSFTW11INT.441 | IdentityAndSignIn.16 | Configure Lsa Protected Process is set to Enabled with UEFI lock. LSA will run as protected process and this configuration is UEFI locked. | Medium |
| MP.JL.MSFTW11INT.442 | ApplicationsAndDevices.24 | Allow Game DVR is set to Block | Medium |
| MP.JL.MSFTW11INT.443 | ApplicationsAndDevices.25 | MSI Allow User Control Over Install is set to Disabled | Medium |
| MP.JL.MSFTW11INT.444 | ApplicationsAndDevices.26 | MSI Always Install With Elevated Privileges is set to Disabled | Medium |
| MP.JL.MSFTW11INT.445 | MicrosoftEdge.1 | Configure Microsoft Defender SmartScreen is set to Enabled | Medium |
| MP.JL.MSFTW11INT.446 | MicrosoftEdge.2 | Prevent bypassing Microsoft Defender SmartScreen prompts for sites is set to Enabled | Medium |
| MP.JL.MSFTW11INT.447 | ApplicationsAndDevices.27 | Configure Windows Ready Print Driver Ranking is set to Enabled | Medium |
| MP.JL.MSFTW11INT.448 | ExperienceAndPrivacy.7 | Let Apps Activate With Voice Above Lock is set to Force deny. Windows apps cannot be activated by voice while the screen is locked, and users cannot change it. | Medium |
| MP.JL.MSFTW11INT.449 | ExperienceAndPrivacy.8 | Allow Indexing Encrypted Stores Or Items is set to Block | Medium |
| MP.JL.MSFTW11INT.450 | DefenderSecurity.7 | Notify Malicious is set to Enabled | Medium |
| MP.JL.MSFTW11INT.451 | DefenderSecurity.8 | Notify Password Reuse is set to Enabled | Medium |
| MP.JL.MSFTW11INT.452 | DefenderSecurity.9 | Notify Unsafe App is set to Enabled | Medium |
| MP.JL.MSFTW11INT.453 | DefenderSecurity.10 | Service Enabled is set to Enabled | Medium |
| MP.JL.MSFTW11INT.454 | DefenderSecurity.11 | Enable Smart Screen In Shell is set to Enabled | Medium |
| MP.JL.MSFTW11INT.455 | DefenderSecurity.12 | Prevent Override For Files In Shell is set to Enabled | Medium |
| MP.JL.MSFTW11INT.456 | WindowsSystem.10 | Enable Sudo is set to Sudo is disabled. | Medium |
| MP.JL.MSFTW11INT.457 | WindowsSystem.11 | Configure Xbox Accessory Management Service Startup Mode is set to Disabled | Medium |
| MP.JL.MSFTW11INT.458 | WindowsSystem.12 | Configure Xbox Live Auth Manager Service Startup Mode is set to Disabled | Medium |
| MP.JL.MSFTW11INT.459 | WindowsSystem.13 | Configure Xbox Live Game Save Service Startup Mode is set to Disabled | Medium |
| MP.JL.MSFTW11INT.460 | WindowsSystem.14 | Configure Xbox Live Networking Service Startup Mode is set to Disabled | Medium |
| MP.JL.MSFTW11INT.461 | WindowsSystem.15 | Enable Xbox Game Save Task is set to Disabled | Medium |
| MP.JL.MSFTW11INT.462 | LocalSecurity.33 | Access From Network is set to *S-1-5-32-544, *S-1-5-32-555 | Medium |
| MP.JL.MSFTW11INT.463 | LocalSecurity.34 | Allow Local Log On is set to *S-1-5-32-544, *S-1-5-32-545 | Medium |
| MP.JL.MSFTW11INT.464 | LocalSecurity.35 | Backup Files And Directories is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.465 | LocalSecurity.36 | Create Global Objects is set to *S-1-5-32-544, *S-1-5-19, *S-1-5-20, *S-1-5-6 | Medium |
| MP.JL.MSFTW11INT.466 | LocalSecurity.37 | Create Page File is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.467 | LocalSecurity.38 | Debug Programs is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.468 | LocalSecurity.39 | Deny Access From Network is set to *S-1-5-113 | Medium |
| MP.JL.MSFTW11INT.469 | LocalSecurity.40 | Deny Remote Desktop Services Log On is set to *S-1-5-113 | Medium |
| MP.JL.MSFTW11INT.470 | LocalSecurity.41 | Impersonate Client is set to *S-1-5-32-544, *S-1-5-6, *S-1-5-19, *S-1-5-20, *S-1-5-99-216390572-1995538116-3857911515-2404958512-2623887229 | Medium |
| MP.JL.MSFTW11INT.471 | LocalSecurity.42 | Load Unload Device Drivers is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.472 | LocalSecurity.43 | Manage Auditing And Security Log is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.473 | LocalSecurity.44 | Manage Volume is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.474 | LocalSecurity.45 | Modify Firmware Environment is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.475 | LocalSecurity.46 | Profile Single Process is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.476 | LocalSecurity.47 | Remote Shutdown is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.477 | LocalSecurity.48 | Restore Files And Directories is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.478 | LocalSecurity.49 | Take Ownership is set to *S-1-5-32-544 | Medium |
| MP.JL.MSFTW11INT.479 | DeviceProtection.7 | Hypervisor Enforced Code Integrity is set to (Enabled with UEFI lock) Turns on Hypervisor-Protected Code Integrity with UEFI lock. | High |
| MP.JL.MSFTW11INT.480 | NetworkSecurity.23 | Allow Auto Connect To Wi Fi Sense Hotspots is set to Block | Medium |
| MP.JL.MSFTW11INT.481 | NetworkSecurity.24 | Allow Internet Sharing is set to Block | Medium |
| MP.JL.MSFTW11INT.482 | AccountProtection.2 | Facial Features Use Enhanced Anti Spoofing is set to true | High |
| MP.JL.MSFTW11INT.483 | ExperienceAndPrivacy.9 | Allow Windows Ink Workspace is set to ink workspace is enabled (feature is turned on), but the user cannot access it above the lock screen. | Medium |
| MP.JL.MSFTW11INT.484 | LocalSecurity.21 | Network Access Restrict Clients Allowed To Make Remote Calls To SAM is set to O:BAG:BAD:(A;;RC;;;BA) | Medium |
