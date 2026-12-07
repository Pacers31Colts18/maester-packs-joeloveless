# NCSC Device Security Guidance - Windows

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [NCSC Device Security Guidance - Windows 11](https://www.ncsc.gov.uk/collection/device-security-guidance/platform-guides) v2.1. One test per setting; tests are numbered in the order they were added (MP.JL.NCSCW11INT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/ncsc-win11-intune
    Connect-Maester
    Invoke-Maester -Pack JL.NCSCW11INT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./ncsc-win11-intune | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/ncsc-win11int.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## ncsc-win11-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.NCSCW11INT.001 | General.1 | Uppercase Letters is set to Allowed | Medium |
| MP.JL.NCSCW11INT.002 | General.2 | Lowercase Letters is set to Allowed | Medium |
| MP.JL.NCSCW11INT.003 | General.3 | Special Characters is set to Allows the use of special characters in PIN. | Medium |
| MP.JL.NCSCW11INT.004 | Defender.1 | Credential Guard is set to (Enabled without lock) Turns on Credential Guard without UEFI lock. | High |
| MP.JL.NCSCW11INT.005 | ApplicationControl.1 | Configuration settings format is set to Use built-in controls | High |
| MP.JL.NCSCW11INT.006 | ApplicationControl.2 | Configuration settings format: Enable App Control for Business policy to trust Windows components and Store apps is set to Use built-in controls: Enforce | High |
| MP.JL.NCSCW11INT.007 | ApplicationControl.3 | Configuration settings format: Select additional rules for trusting apps is set to Use built-in controls: Trust apps from managed installers | High |
| MP.JL.NCSCW11INT.008 | ASR.1 | Block Adobe Reader from creating child processes is set to Block | High |
| MP.JL.NCSCW11INT.009 | ASR.2 | Block execution of potentially obfuscated scripts is set to Block | High |
| MP.JL.NCSCW11INT.010 | ASR.3 | Block Win32 API calls from Office macros is set to Block | High |
| MP.JL.NCSCW11INT.011 | ASR.4 | Block credential stealing from the Windows local security authority subsystem is set to Block | High |
| MP.JL.NCSCW11INT.012 | ASR.5 | Block executable files from running unless they meet a prevalence, age, or trusted list criterion is set to Block | High |
| MP.JL.NCSCW11INT.013 | ASR.6 | Block JavaScript or VBScript from launching downloaded executable content is set to Block | High |
| MP.JL.NCSCW11INT.014 | ASR.7 | Block Office communication application from creating child processes is set to Block | High |
| MP.JL.NCSCW11INT.015 | ASR.8 | Block all Office applications from creating child processes is set to Block | High |
| MP.JL.NCSCW11INT.016 | ASR.9 | Block untrusted and unsigned processes that run from USB is set to Block | High |
| MP.JL.NCSCW11INT.017 | ASR.10 | Block process creations originating from PSExec and WMI commands is set to Block | High |
| MP.JL.NCSCW11INT.018 | ASR.11 | Block persistence through WMI event subscription is set to Block | High |
| MP.JL.NCSCW11INT.019 | ASR.12 | Block Office applications from creating executable content is set to Block | High |
| MP.JL.NCSCW11INT.020 | ASR.13 | Block Office applications from injecting code into other processes is set to Block | High |
| MP.JL.NCSCW11INT.021 | ASR.14 | Use advanced protection against ransomware is set to Block | High |
| MP.JL.NCSCW11INT.022 | ASR.15 | Block executable content from email client and webmail is set to Block | High |
| MP.JL.NCSCW11INT.023 | ASR.16 | Block abuse of exploited vulnerable signed drivers (Device) is set to Block | High |
| MP.JL.NCSCW11INT.024 | ASR.17 | Enable Controlled Folder Access is set to Enabled | High |
| MP.JL.NCSCW11INT.025 | BitLocker.1 | Require Device Encryption is set to Enabled | High |
| MP.JL.NCSCW11INT.026 | BitLocker.2 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later) is set to Enabled | High |
| MP.JL.NCSCW11INT.027 | BitLocker.3 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for fixed data drives is set to Enabled: XTS-AES 128-bit (default) | High |
| MP.JL.NCSCW11INT.028 | BitLocker.4 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for operating system drives is set to Enabled: XTS-AES 128-bit (default) | High |
| MP.JL.NCSCW11INT.029 | BitLocker.5 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for removable data drives is set to Enabled: AES-CBC 128-bit  (default) | High |
| MP.JL.NCSCW11INT.030 | BitLocker.6 | Allow Warning For Other Disk Encryption is set to Disabled | Medium |
| MP.JL.NCSCW11INT.031 | BitLocker.7 | Allow Warning For Other Disk Encryption: Allow Standard User Encryption is set to Disabled: Enabled | Medium |
| MP.JL.NCSCW11INT.032 | BitLocker.8 | Configure Recovery Password Rotation is set to Refresh on for both Entra ID-joined and hybrid-joined devices | Medium |
| MP.JL.NCSCW11INT.033 | BitLocker.9 | Require additional authentication at startup is set to Enabled | Medium |
| MP.JL.NCSCW11INT.034 | BitLocker.10 | Require additional authentication at startup: Allow BitLocker without a compatible TPM (requires a password or a startup key on a USB flash drive) is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.035 | BitLocker.11 | Require additional authentication at startup: Configure TPM startup key and PIN is set to Enabled: Do not allow startup key and PIN with TPM | Medium |
| MP.JL.NCSCW11INT.036 | BitLocker.12 | Require additional authentication at startup: Configure TPM startup key is set to Enabled: Do not allow startup key with TPM | Medium |
| MP.JL.NCSCW11INT.037 | BitLocker.13 | Require additional authentication at startup: Configure TPM startup PIN is set to Enabled: Allow startup PIN with TPM | Medium |
| MP.JL.NCSCW11INT.038 | BitLocker.14 | Require additional authentication at startup: Configure TPM startup is set to Enabled: Allow TPM | Medium |
| MP.JL.NCSCW11INT.039 | BitLocker.15 | Configure minimum PIN length for startup is set to Enabled | Medium |
| MP.JL.NCSCW11INT.040 | BitLocker.16 | Configure minimum PIN length for startup: Minimum characters is set to Enabled: 6 | Medium |
| MP.JL.NCSCW11INT.041 | BitLocker.17 | Choose how BitLocker-protected operating system drives can be recovered is set to Enabled | Medium |
| MP.JL.NCSCW11INT.042 | BitLocker.18 | Choose how BitLocker-protected operating system drives can be recovered: OSRecoveryKeyUsageDropDown_Name is set to Enabled: Allow 256-bit recovery key | Medium |
| MP.JL.NCSCW11INT.043 | BitLocker.19 | Choose how BitLocker-protected operating system drives can be recovered: Configure user storage of BitLocker recovery information is set to Enabled: Require 48-digit recovery password | Medium |
| MP.JL.NCSCW11INT.044 | BitLocker.20 | Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.045 | BitLocker.21 | Choose how BitLocker-protected operating system drives can be recovered: Configure storage of BitLocker recovery information to AD DS is set to Enabled: Store recovery passwords and key packages | Medium |
| MP.JL.NCSCW11INT.046 | BitLocker.22 | Choose how BitLocker-protected operating system drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for operating system drives is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.047 | BitLocker.23 | Choose how BitLocker-protected operating system drives can be recovered: Omit recovery options from the BitLocker setup wizard is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.048 | BitLocker.24 | Choose how BitLocker-protected operating system drives can be recovered: Save BitLocker recovery information to AD DS for operating system drives is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.049 | BitLocker.25 | Deny write access to removable drives not protected by BitLocker is set to Enabled | Medium |
| MP.JL.NCSCW11INT.050 | BitLocker.26 | Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.051 | BitLocker.27 | Enforce drive encryption type on operating system drives is set to Enabled | High |
| MP.JL.NCSCW11INT.052 | BitLocker.28 | Enforce drive encryption type on operating system drives: Select the encryption type is set to Enabled: Allow user to choose (default) | High |
| MP.JL.NCSCW11INT.053 | BitLocker.29 | Deny write access to fixed drives not protected by BitLocker is set to Enabled | Medium |
| MP.JL.NCSCW11INT.054 | DefenderAntivirus.1 | Disable Local Admin Merge is set to Disable Local Admin Merge | Medium |
| MP.JL.NCSCW11INT.055 | DefenderAntivirus.2 | Enable Network Protection is set to Enabled (block mode) | Medium |
| MP.JL.NCSCW11INT.056 | DefenderAntivirus.3 | Allow Archive Scanning is set to Allowed. Scans the archive files. | Medium |
| MP.JL.NCSCW11INT.057 | DefenderAntivirus.4 | Allow Behavior Monitoring is set to Allowed. Turns on real-time behavior monitoring. | Medium |
| MP.JL.NCSCW11INT.058 | DefenderAntivirus.5 | Allow Cloud Protection is set to Allowed. Turns on Cloud Protection. | Medium |
| MP.JL.NCSCW11INT.059 | DefenderAntivirus.6 | Allow Email Scanning is set to Allowed. Turns on email scanning. | Medium |
| MP.JL.NCSCW11INT.060 | DefenderAntivirus.7 | Allow scanning of all downloaded files and attachments is set to Allowed. | Medium |
| MP.JL.NCSCW11INT.061 | DefenderAntivirus.8 | [Deprecated] Allow Intrusion Prevention System is set to Allowed. | Medium |
| MP.JL.NCSCW11INT.062 | DefenderAntivirus.9 | Allow On Access Protection is set to Allowed. | Medium |
| MP.JL.NCSCW11INT.063 | DefenderAntivirus.10 | Allow Realtime Monitoring is set to Allowed. Turns on and runs the real-time monitoring service. | High |
| MP.JL.NCSCW11INT.064 | DefenderAntivirus.11 | Allow Scanning Network Files is set to Allowed. Scans network files. | Medium |
| MP.JL.NCSCW11INT.065 | DefenderAntivirus.12 | Allow Script Scanning is set to Allowed. | Medium |
| MP.JL.NCSCW11INT.066 | DefenderAntivirus.13 | Check For Signatures Before Running Scan is set to Enabled | Medium |
| MP.JL.NCSCW11INT.067 | DefenderAntivirus.14 | Cloud Block Level is set to High | Medium |
| MP.JL.NCSCW11INT.068 | DefenderAntivirus.15 | Cloud Extended Timeout is set to 50 | Medium |
| MP.JL.NCSCW11INT.069 | DefenderAntivirus.16 | Days To Retain Cleaned Malware is set to 0 | Medium |
| MP.JL.NCSCW11INT.070 | DefenderAntivirus.17 | PUA Protection is set to PUA Protection on. Detected items are blocked. They will show in history along with other threats. | Medium |
| MP.JL.NCSCW11INT.071 | DefenderAntivirus.18 | Scan Parameter is set to Full scan | Medium |
| MP.JL.NCSCW11INT.072 | DefenderAntivirus.19 | Schedule Quick Scan Time is set to 1080 | Medium |
| MP.JL.NCSCW11INT.073 | DefenderAntivirus.20 | Schedule Scan Day is set to Saturday | Medium |
| MP.JL.NCSCW11INT.074 | DefenderAntivirus.21 | Schedule Scan Time is set to 1080 | Medium |
| MP.JL.NCSCW11INT.075 | DefenderAntivirus.22 | Signature Update Interval is set to 1 | Medium |
| MP.JL.NCSCW11INT.076 | DefenderAntivirus.23 | Submit Samples Consent is set to Send safe samples automatically. | Medium |
| MP.JL.NCSCW11INT.077 | DefenderAntivirus.24 | Remediation action for Low severity threats is set to Quarantine. Moves files to quarantine. | Medium |
| MP.JL.NCSCW11INT.078 | DefenderAntivirus.25 | Remediation action for Moderate severity threats is set to Quarantine. Moves files to quarantine. | Medium |
| MP.JL.NCSCW11INT.079 | DefenderAntivirus.26 | Remediation action for High severity threats is set to Quarantine. Moves files to quarantine. | Medium |
| MP.JL.NCSCW11INT.080 | DefenderAntivirus.27 | Remediation action for Severe threats is set to Quarantine. Moves files to quarantine. | Medium |
| MP.JL.NCSCW11INT.081 | Defender.2 | Turn on definition retirement is set to Enabled | Medium |
| MP.JL.NCSCW11INT.082 | Defender.3 | Turn on protocol recognition is set to Enabled | Medium |
| MP.JL.NCSCW11INT.083 | Defender.4 | Allow Smart Screen is set to Allow | Medium |
| MP.JL.NCSCW11INT.084 | Defender.5 | Prevent Smart Screen Prompt Override is set to Enabled | Medium |
| MP.JL.NCSCW11INT.085 | Defender.6 | Avg CPU Load Factor is set to 50 | Medium |
| MP.JL.NCSCW11INT.086 | Defender.7 | Excluded Paths is set to %ProgramFiles%\Microsoft\, %ProgramFiles%\Windows Defender Advanced Threat Protection\, %ProgramFiles%\Windows Defender\, %ProgramFiles(x86)%\Windows Defender\, %windir%\Security\Database\*.chk, %windir%\Security\Database\\.edb, windir%\Security\Database\*.jrs, %windir%\Security\Database\*.log, %windir%\Security\Database\*.sdb, %windir%\Security\Database\*.xml, %windir%\Security\Database\*.csv, %windir%\Security\Database\*.cmtx, %windir%\SoftwareDistribution\Datastore\Datastore.edb, %windir%\SoftwareDistribution\Datastore\Logs\edb*.jrs, %windir%\SoftwareDistribution\Datastore\\\\Logs\edb.chk, %windir%\SoftwareDistribution\Datastore\Logs\tmp.edb, %windir%\SoftwareDistribution\Datastore\Logs\res*.log, %windir%\SoftwareDistribution\Datastore\Logs\res*.jrs, %ProgramFiles(x86)%\Microsoft Intune Management Extension\Content\, %windir%\IMECache\ | Medium |
| MP.JL.NCSCW11INT.087 | Defender.8 | Excluded Processes is set to %windir%\System32\ApplicationFrameHost.exe, %windir%\System32\SearchIndexer.exe, %ProgramFiles%\Windows Defender\MSASCuiL.exe, %ProgramFiles%\Windows Defender\MSASCui.exe, %ProgramFiles%\Windows Defender\MpCmdRun.exe, %ProgramFiles%\Windows Defender\MsMpEng.exe, %ProgramFiles%\Windows Defender\NisSrv.exe, %windir%\System32\wlanext.exe, %windir%\System32\Lsalso.exe, %windir%\System32\AppVClient.exe | Medium |
| MP.JL.NCSCW11INT.088 | Defender.9 | Configure System Guard Launch is set to Unmanaged Enables Secure Launch if supported by hardware | Medium |
| MP.JL.NCSCW11INT.089 | Defender.10 | Enable Virtualization Based Security is set to enable virtualization based security. | Medium |
| MP.JL.NCSCW11INT.090 | Defender.11 | Require Platform Security Features is set to Turns on VBS with Secure Boot and direct memory access (DMA). DMA requires hardware support. | Medium |
| MP.JL.NCSCW11INT.091 | Defender.12 | Notify Malicious is set to Enabled | Medium |
| MP.JL.NCSCW11INT.092 | WindowsSecurityExperience.1 | Disable Family UI is set to (Enable) The users cannot see the display of the family options area in Windows Defender Security Center. | Medium |
| MP.JL.NCSCW11INT.093 | DeviceControl.1 | Allow installation of devices that match any of these device instance IDs is set to Enabled | Medium |
| MP.JL.NCSCW11INT.094 | DeviceControl.2 | Prevent installation of devices using drivers that match these device setup classes is set to Enabled | Medium |
| MP.JL.NCSCW11INT.095 | DeviceControl.3 | Prevent installation of devices using drivers that match these device setup classes: Prevented Classes is set to Enabled: {d48179be-ec20-11d1-b6b8-00c04fa372a7}, {7ebefbc0-3200-11d2-b4c2-00a0C9697d07}, {c06ff265-ae09-48f0-812c-16753d7cba83}, {6bdd1fc1-810f-11d0-bec7-08002be2092f} | Medium |
| MP.JL.NCSCW11INT.096 | DeviceControl.4 | Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed. is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.097 | DeviceControl.5 | Prevent installation of devices that match any of these device IDs is set to Enabled | Medium |
| MP.JL.NCSCW11INT.098 | DeviceControl.6 | Prevent installation of devices that match any of these device IDs: Prevented device IDs is set to Enabled: PCI\CC_0C0A | Medium |
| MP.JL.NCSCW11INT.099 | DeviceControl.7 | Prevent installation of devices that match any of these device IDs: Also apply to matching devices that are already installed. is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.100 | DeviceControl.8 | Device Enumeration Policy is set to Block all (Most restrictive) | Medium |
| MP.JL.NCSCW11INT.101 | DeviceControl.9 | WPD Devices: Deny write access is set to Disabled | Medium |
| MP.JL.NCSCW11INT.102 | DeviceControl.10 | Allow Advertising is set to Block | Medium |
| MP.JL.NCSCW11INT.103 | DeviceControl.11 | Allow Prompted Proximal Connections is set to Block | Medium |
| MP.JL.NCSCW11INT.104 | DeviceControl.12 | Allow Discoverable Mode is set to Block | Medium |
| MP.JL.NCSCW11INT.105 | DeviceControl.13 | Allow Prepairing is set to Block | Medium |
| MP.JL.NCSCW11INT.106 | DeviceControl.14 | Allow Full Scan Removable Drive Scanning is set to Allowed. Scans removable drives. | Medium |
| MP.JL.NCSCW11INT.107 | DeviceControl.15 | Allow Bluetooth is set to Disallow Bluetooth. The radio in the Bluetooth control panel will be grayed out and the user will not be able to turn Bluetooth on. | Medium |
| MP.JL.NCSCW11INT.108 | DeviceControl.16 | WPD Devices: Deny read access is set to Disabled | Medium |
| MP.JL.NCSCW11INT.109 | DeviceControl.17 | Allow Direct Memory Access is set to Block | Medium |
| MP.JL.NCSCW11INT.110 | Edge.1 | Allow download restrictions is set to Enabled | Medium |
| MP.JL.NCSCW11INT.111 | Edge.2 | Allow download restrictions: Download restrictions (Device) is set to Enabled: Block dangerous downloads | Medium |
| MP.JL.NCSCW11INT.112 | Edge.3 | Ask where to save downloaded files is set to Enabled | Medium |
| MP.JL.NCSCW11INT.113 | Edge.4 | Configure Internet Explorer integration is set to Disabled | Medium |
| MP.JL.NCSCW11INT.114 | Edge.5 | Control where developer tools can be used is set to Enabled | Medium |
| MP.JL.NCSCW11INT.115 | Edge.6 | Control where developer tools can be used: Control where developer tools can be used (Device) is set to Enabled: Don't allow using the developer tools | Medium |
| MP.JL.NCSCW11INT.116 | Edge.7 | Configure Microsoft Defender SmartScreen is set to Enabled | Medium |
| MP.JL.NCSCW11INT.117 | Edge.8 | Configure Microsoft Defender SmartScreen to block potentially unwanted apps is set to Enabled | Medium |
| MP.JL.NCSCW11INT.118 | General.4 | Allow Toasts is set to Block | Medium |
| MP.JL.NCSCW11INT.119 | General.5 | Apply UAC restrictions to local accounts on network logons is set to Enabled | Medium |
| MP.JL.NCSCW11INT.120 | General.6 | Configure SMB v1 client driver is set to Enabled | Medium |
| MP.JL.NCSCW11INT.121 | General.7 | Configure SMB v1 client driver: Configure MrxSmb10 driver is set to Enabled: Disable driver (recommended) | Medium |
| MP.JL.NCSCW11INT.122 | General.8 | Configure SMB v1 server is set to Disabled | Medium |
| MP.JL.NCSCW11INT.123 | General.9 | Enable Structured Exception Handling Overwrite Protection (SEHOP) is set to Enabled | Medium |
| MP.JL.NCSCW11INT.124 | General.10 | WDigest Authentication (disabling may require KB2871997) is set to Disabled | Medium |
| MP.JL.NCSCW11INT.125 | General.11 | MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing) is set to Enabled | Medium |
| MP.JL.NCSCW11INT.126 | General.12 | MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing): DisableIPSourceRoutingIPv6 is set to Enabled: Highest protection, source routing is completely disabled | Medium |
| MP.JL.NCSCW11INT.127 | General.13 | MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing) is set to Enabled | Medium |
| MP.JL.NCSCW11INT.128 | General.14 | MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing): DisableIPSourceRouting is set to Enabled: Highest protection, source routing is completely disabled | Medium |
| MP.JL.NCSCW11INT.129 | General.15 | MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes is set to Disabled | Medium |
| MP.JL.NCSCW11INT.130 | General.16 | MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers is set to Enabled | Medium |
| MP.JL.NCSCW11INT.131 | General.17 | Prohibit installation and configuration of Network Bridge on your DNS domain network is set to Disabled | Medium |
| MP.JL.NCSCW11INT.132 | General.18 | Hardened UNC Paths is set to Enabled | Medium |
| MP.JL.NCSCW11INT.133 | General.19 | Hardened UNC Paths: Name is set to Enabled: \\*\NETLOGON, \\*\SYSVOL | Medium |
| MP.JL.NCSCW11INT.134 | General.20 | Hardened UNC Paths: Value is set to Enabled: RequireMutualAuthentication=1, RequireIntegrity=1 | Medium |
| MP.JL.NCSCW11INT.135 | General.21 | Prohibit connection to non-domain networks when connected to domain authenticated network is set to Enabled | Medium |
| MP.JL.NCSCW11INT.136 | General.22 | Remote host allows delegation of non-exportable credentials is set to Enabled | Medium |
| MP.JL.NCSCW11INT.137 | General.23 | Boot-Start Driver Initialization Policy is set to Enabled | Medium |
| MP.JL.NCSCW11INT.138 | General.24 | Boot-Start Driver Initialization Policy: Choose the boot-start drivers that can be initialized is set to Enabled: Good, unknown and bad but critical | Medium |
| MP.JL.NCSCW11INT.139 | General.25 | Turn off downloading of print drivers over HTTP is set to Enabled | Medium |
| MP.JL.NCSCW11INT.140 | General.26 | Turn off Internet download for Web publishing and online ordering wizards is set to Enabled | Medium |
| MP.JL.NCSCW11INT.141 | General.27 | Allow standby states (S1-S3) when sleeping (on battery) is set to Disabled | Medium |
| MP.JL.NCSCW11INT.142 | General.28 | Allow standby states (S1-S3) when sleeping (plugged in) is set to Disabled | Medium |
| MP.JL.NCSCW11INT.143 | General.29 | Configure Solicited Remote Assistance is set to Disabled | Medium |
| MP.JL.NCSCW11INT.144 | General.30 | Restrict Unauthenticated RPC clients is set to Enabled | Medium |
| MP.JL.NCSCW11INT.145 | General.31 | Restrict Unauthenticated RPC clients: RPC Runtime Unauthenticated Client Restriction to Apply is set to Enabled: Authenticated | Medium |
| MP.JL.NCSCW11INT.146 | General.32 | Allow Microsoft accounts to be optional is set to Enabled | Medium |
| MP.JL.NCSCW11INT.147 | General.33 | Disallow Autoplay for non-volume devices is set to Enabled | Medium |
| MP.JL.NCSCW11INT.148 | General.34 | Set the default behavior for AutoRun is set to Enabled | Medium |
| MP.JL.NCSCW11INT.149 | General.35 | Set the default behavior for AutoRun: Default AutoRun Behavior is set to Enabled: Do not execute any autorun commands | Medium |
| MP.JL.NCSCW11INT.150 | General.36 | Turn off Autoplay is set to Enabled | Medium |
| MP.JL.NCSCW11INT.151 | General.37 | Turn off Autoplay: Turn off Autoplay on is set to Enabled: All drives | Medium |
| MP.JL.NCSCW11INT.152 | General.38 | Specify the maximum log file size (KB) is set to Enabled | Medium |
| MP.JL.NCSCW11INT.153 | General.39 | Specify the maximum log file size (KB): Maximum Log Size (KB) is set to Enabled: 196608 | Medium |
| MP.JL.NCSCW11INT.154 | General.40 | Turn off Data Execution Prevention for Explorer is set to Disabled | Medium |
| MP.JL.NCSCW11INT.155 | General.41 | Turn off heap termination on corruption is set to Disabled | Medium |
| MP.JL.NCSCW11INT.156 | General.42 | Do not allow passwords to be saved is set to Enabled | Medium |
| MP.JL.NCSCW11INT.157 | General.43 | Do not allow drive redirection is set to Enabled | Medium |
| MP.JL.NCSCW11INT.158 | General.44 | Always prompt for password upon connection is set to Enabled | Medium |
| MP.JL.NCSCW11INT.159 | General.45 | Require secure RPC communication is set to Enabled | Medium |
| MP.JL.NCSCW11INT.160 | General.46 | Require user authentication for remote connections by using Network Level Authentication is set to Enabled | Medium |
| MP.JL.NCSCW11INT.161 | General.47 | Set client connection encryption level is set to Enabled | Medium |
| MP.JL.NCSCW11INT.162 | General.48 | Set client connection encryption level: Encryption Level is set to Enabled: High Level | Medium |
| MP.JL.NCSCW11INT.163 | General.49 | Disable Windows Error Reporting is set to Enabled | Medium |
| MP.JL.NCSCW11INT.164 | General.50 | Turn on PowerShell Script Block Logging is set to Enabled | Medium |
| MP.JL.NCSCW11INT.165 | General.51 | Turn on PowerShell Script Block Logging: Log script block invocation start / stop events is set to Enabled: TRUE | Medium |
| MP.JL.NCSCW11INT.166 | General.52 | Allow Basic authentication is set to Disabled | Medium |
| MP.JL.NCSCW11INT.167 | General.53 | Allow unencrypted traffic is set to Disabled | Medium |
| MP.JL.NCSCW11INT.168 | General.54 | Disallow Digest authentication is set to Enabled | Medium |
| MP.JL.NCSCW11INT.169 | General.55 | Allow Basic authentication is set to Disabled | Medium |
| MP.JL.NCSCW11INT.170 | General.56 | Allow unencrypted traffic is set to Disabled | Medium |
| MP.JL.NCSCW11INT.171 | General.57 | Disallow WinRM from storing RunAs credentials is set to Enabled | Medium |
| MP.JL.NCSCW11INT.172 | General.58 | MDM Wins Over GP is set to The MDM policy is used and the GP policy is blocked. | Medium |
| MP.JL.NCSCW11INT.173 | General.59 | Allow Manual MDM Unenrollment is set to Block | Medium |
| MP.JL.NCSCW11INT.174 | General.60 | Allow Advanced Gaming Services is set to Block | Medium |
| MP.JL.NCSCW11INT.175 | General.61 | Enable Insecure Guest Logons is set to Disabled | Medium |
| MP.JL.NCSCW11INT.176 | General.62 | Accounts Block Microsoft Accounts is set to Enabled (users can't add Microsoft accounts). | Medium |
| MP.JL.NCSCW11INT.177 | General.63 | Accounts Limit Local Account Use Of Blank Passwords To Console Logon Only is set to Enabled | Medium |
| MP.JL.NCSCW11INT.178 | General.64 | Interactive Logon Machine Inactivity Limit is set to 900 | Medium |
| MP.JL.NCSCW11INT.179 | General.65 | Interactive Logon Smart Card Removal Behavior is set to Lock Workstation | Medium |
| MP.JL.NCSCW11INT.180 | General.66 | Microsoft Network Client Digitally Sign Communications Always is set to Enable | Medium |
| MP.JL.NCSCW11INT.181 | General.67 | Microsoft Network Server Digitally Sign Communications If Client Agrees is set to Enable | Medium |
| MP.JL.NCSCW11INT.182 | General.68 | Network Access Do Not Allow Anonymous Enumeration Of Sam Accounts And Shares is set to Enabled | Medium |
| MP.JL.NCSCW11INT.183 | General.69 | Network Access Restrict Anonymous Access To Named Pipes And Shares is set to Enable | Medium |
| MP.JL.NCSCW11INT.184 | General.71 | Network Security Do Not Store LAN Manager Hash Value On Next Password Change is set to Enable | Medium |
| MP.JL.NCSCW11INT.185 | General.72 | Network Security LAN Manager Authentication Level is set to Send LM and NTLMv2 responses only. Refuse LM and NTLM | Medium |
| MP.JL.NCSCW11INT.186 | General.73 | Network Security Minimum Session Security For NTLMSSP Based Clients is set to Require NTLM and 128-bit encryption | Medium |
| MP.JL.NCSCW11INT.187 | General.74 | Network Security Minimum Session Security For NTLMSSP Based Servers is set to Require NTLM and 128-bit encryption | Medium |
| MP.JL.NCSCW11INT.188 | General.75 | User Account Control Behavior Of The Elevation Prompt For Administrators is set to Prompt for credentials on the secure desktop | Medium |
| MP.JL.NCSCW11INT.189 | General.76 | User Account Control Behavior Of The Elevation Prompt For Standard Users is set to Automatically deny elevation requests | Medium |
| MP.JL.NCSCW11INT.190 | General.77 | User Account Control Detect Application Installations And Prompt For Elevation is set to Enable | Medium |
| MP.JL.NCSCW11INT.191 | General.78 | User Account Control Only Elevate UI Access Applications That Are Installed In Secure Locations is set to Enabled: Application runs with UIAccess integrity only if it resides in secure location. | Medium |
| MP.JL.NCSCW11INT.192 | General.79 | User Account Control Run All Administrators In Admin Approval Mode is set to Enabled | Medium |
| MP.JL.NCSCW11INT.193 | General.80 | User Account Control Use Admin Approval Mode is set to Enable | Medium |
| MP.JL.NCSCW11INT.194 | General.81 | User Account Control Virtualize File And Registry Write Failures To Per User Locations is set to Enabled | Medium |
| MP.JL.NCSCW11INT.195 | General.82 | Allow Developer Unlock is set to Explicit deny. | Medium |
| MP.JL.NCSCW11INT.196 | General.83 | Allow Game DVR is set to Block | Medium |
| MP.JL.NCSCW11INT.197 | General.84 | MSI Allow User Control Over Install is set to Disabled | Medium |
| MP.JL.NCSCW11INT.198 | General.85 | MSI Always Install With Elevated Privileges is set to Disabled | Medium |
| MP.JL.NCSCW11INT.199 | General.86 | Require Private Store Only is set to Only Private store is enabled. | Medium |
| MP.JL.NCSCW11INT.200 | General.87 | Enterprise IP Ranges Are Authoritative is set to Enable | Medium |
| MP.JL.NCSCW11INT.201 | General.88 | Enterprise Proxy Servers Are Authoritative is set to Enable | Medium |
| MP.JL.NCSCW11INT.202 | General.89 | Let Apps Activate With Voice Above Lock is set to Force deny. Windows apps cannot be activated by voice while the screen is locked, and users cannot change it. | Medium |
| MP.JL.NCSCW11INT.203 | General.90 | Allow Add Provisioning Package is set to Block | Medium |
| MP.JL.NCSCW11INT.204 | General.91 | Allow Remove Provisioning Package is set to Block | Medium |
| MP.JL.NCSCW11INT.205 | General.92 | Allow Telemetry is set to Basic | Medium |
| MP.JL.NCSCW11INT.206 | General.93 | Configure Xbox Accessory Management Service Startup Mode is set to Disabled | Medium |
| MP.JL.NCSCW11INT.207 | General.94 | Configure Xbox Live Auth Manager Service Startup Mode is set to Disabled | Medium |
| MP.JL.NCSCW11INT.208 | General.95 | Configure Xbox Live Game Save Service Startup Mode is set to Disabled | Medium |
| MP.JL.NCSCW11INT.209 | General.96 | Configure Xbox Live Networking Service Startup Mode is set to Disabled | Medium |
| MP.JL.NCSCW11INT.210 | General.97 | Allow Auto Connect To Wi Fi Sense Hotspots is set to Block | Medium |
| MP.JL.NCSCW11INT.211 | General.98 | Allow Internet Sharing is set to Block | Medium |
| MP.JL.NCSCW11INT.212 | General.99 | Allow Use of Biometrics is set to TRUE | Medium |
| MP.JL.NCSCW11INT.213 | General.100 | Enable Pin Recovery is set to TRUE | Medium |
| MP.JL.NCSCW11INT.214 | General.101 | Expiration is set to 0 | Medium |
| MP.JL.NCSCW11INT.215 | General.102 | Minimum PIN Length is set to 6 | Medium |
| MP.JL.NCSCW11INT.216 | General.103 | PIN History is set to 0 | Medium |
| MP.JL.NCSCW11INT.217 | General.104 | Require Security Device is set to TRUE | Medium |
| MP.JL.NCSCW11INT.218 | General.105 | Use Windows Hello For Business (Device) is set to TRUE | Medium |
| MP.JL.NCSCW11INT.219 | General.106 | Facial Features Use Enhanced Anti Spoofing is set to TRUE | Medium |
| MP.JL.NCSCW11INT.220 | WindowsSecurityExperience.2 | Disable App Browser UI is set to (Disable) The users can see the display of the app and browser protection area in Windows Defender Security Center. | Medium |
| MP.JL.NCSCW11INT.221 | WindowsSecurityExperience.3 | Disable Health UI is set to (Disable) The users can see the display of the device performance and health area in Windows Defender Security Center. | Medium |
| MP.JL.NCSCW11INT.222 | WindowsSecurityExperience.4 | Disable Network UI is set to (Disable) The users can see the display of the firewall and network protection area in Windows Defender Security Center. | Medium |
| MP.JL.NCSCW11INT.223 | WindowsSecurityExperience.5 | Disable Virus UI is set to (Disable) The users can see the display of the virus and threat protection area in Windows Defender Security Center. | Medium |
| MP.JL.NCSCW11INT.224 | WindowsSecurityExperience.6 | Disable Account Protection UI is set to (Disable) The users can see the display of the Account protection area in Windows Defender Security Center. | Medium |
| MP.JL.NCSCW11INT.225 | WindowsSecurityExperience.7 | Disable Clear Tpm Button is set to (Enabled) The security processor troubleshooting page will not show a button to initiate the process to clear the security processor (TPM) | Medium |
| MP.JL.NCSCW11INT.226 | WindowsSecurityExperience.8 | Disable Device Security UI is set to (Disable) The users can see the display of the Device security area in Windows Defender Security Center. | Medium |
| MP.JL.NCSCW11INT.227 | WindowsSecurityExperience.9 | Hide Windows Security Notification Area Control is set to Disabled | Medium |
| MP.JL.NCSCW11INT.228 | WindowsSecurityExperience.10 | Hide Ransomware Data Recovery is set to (Disable or not configured) The Ransomware data recovery area will be visible. | Medium |
| MP.JL.NCSCW11INT.229 | WindowsSecurityExperience.11 | Disable Tpm Firmware Update Warning is set to (Disable or Not configured) A warning will be displayed if the firmware of the security processor (TPM) should be updated for TPMs that have a vulnerability. | Medium |
| MP.JL.NCSCW11INT.230 | WindowsSecurityExperience.12 | Configuration Protection (Device) (Preview) is set to Tamper Protection (On) | Medium |
| MP.JL.NCSCW11INT.231 | SurfaceDFCI.1 | changeUefiSettingsPermission is set to none | Medium |
| MP.JL.NCSCW11INT.232 | SurfaceDFCI.2 | bootFromBuiltInNetworkAdapters is set to notConfigured | Medium |
| MP.JL.NCSCW11INT.233 | ApplicationControl.4 | Enable Smart Screen In Shell is set to Enabled | Medium |
| MP.JL.NCSCW11INT.234 | ApplicationControl.5 | Prevent Override For Files In Shell is set to Enabled | Medium |
| MP.JL.NCSCW11INT.235 | General.70 | Network Access Restrict Clients Allowed To Make Remote Calls To SAM is set to O:BAG:BAD:(A;;RC;;;BA) | Medium |
