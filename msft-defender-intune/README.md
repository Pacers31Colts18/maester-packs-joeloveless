# Microsoft Defender for Endpoint Security Baseline - v24H1

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [Microsoft Defender for Endpoint Security Baseline - v24H1](https://learn.microsoft.com/en-us/intune/device-security/security-baselines/ref-defender-settings?pivots=mde-v24h1). One test per setting; tests are numbered in the order they were added (MP.JL.MSFTDEFINT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/msft-defender-intune
    Connect-Maester
    Invoke-Maester -Pack JL.MSFTDEFINT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./msft-defender-intune | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/msft-defint.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## msft-defender-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.MSFTDEFINT.001 | DeviceInstallationRestrictions.1 | Prevent installation of devices using drivers that match these device setup classes is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.002 | DeviceInstallationRestrictions.2 | Prevent installation of devices using drivers that match these device setup classes: Prevented Classes is set to Enabled: {d48179be-ec20-11d1-b6b8-00c04fa372a7} | Medium |
| MP.JL.MSFTDEFINT.003 | DeviceInstallationRestrictions.3 | Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed. is set to Enabled: False | Medium |
| MP.JL.MSFTDEFINT.004 | FixedDataDrives.1 | Choose how BitLocker-protected fixed drives can be recovered is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.005 | FixedDataDrives.2 | Choose how BitLocker-protected fixed drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.006 | FixedDataDrives.3 | Choose how BitLocker-protected fixed drives can be recovered: Allow data recovery agent is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.007 | FixedDataDrives.4 | Choose how BitLocker-protected fixed drives can be recovered: Configure storage of BitLocker recovery information to AD DS is set to Enabled: Backup recovery passwords and key packages | Medium |
| MP.JL.MSFTDEFINT.008 | FixedDataDrives.5 | Choose how BitLocker-protected fixed drives can be recovered: FDVRecoveryKeyUsageDropDown_Name is set to Enabled: Allow 256-bit recovery key | Medium |
| MP.JL.MSFTDEFINT.009 | FixedDataDrives.6 | Choose how BitLocker-protected fixed drives can be recovered: Save BitLocker recovery information to AD DS for fixed data drives is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.010 | FixedDataDrives.7 | Choose how BitLocker-protected fixed drives can be recovered: Omit recovery options from the BitLocker setup wizard is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.011 | FixedDataDrives.8 | Choose how BitLocker-protected fixed drives can be recovered: Configure user storage of BitLocker recovery information is set to Enabled: Allow 48-digit recovery password | Medium |
| MP.JL.MSFTDEFINT.012 | FixedDataDrives.9 | Deny write access to fixed drives not protected by BitLocker is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.013 | FixedDataDrives.10 | Enforce drive encryption type on fixed data drives is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.014 | FixedDataDrives.11 | Enforce drive encryption type on fixed data drives: Select the encryption type is set to Enabled: Used Space Only encryption | Medium |
| MP.JL.MSFTDEFINT.015 | OperatingSystemDrives.1 | Allow devices compliant with InstantGo or HSTI to opt out of pre-boot PIN. is set to Disabled | Medium |
| MP.JL.MSFTDEFINT.016 | OperatingSystemDrives.2 | Allow enhanced PINs for startup is set to Disabled | Medium |
| MP.JL.MSFTDEFINT.017 | OperatingSystemDrives.3 | Choose how BitLocker-protected operating system drives can be recovered is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.018 | OperatingSystemDrives.4 | Choose how BitLocker-protected operating system drives can be recovered: Omit recovery options from the BitLocker setup wizard is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.019 | OperatingSystemDrives.5 | Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.020 | OperatingSystemDrives.6 | Choose how BitLocker-protected operating system drives can be recovered: OSRecoveryKeyUsageDropDown_Name is set to Enabled: Allow 256-bit recovery key | Medium |
| MP.JL.MSFTDEFINT.021 | OperatingSystemDrives.7 | Choose how BitLocker-protected operating system drives can be recovered: Configure storage of BitLocker recovery information to AD DS is set to Enabled: Store recovery passwords and key packages | Medium |
| MP.JL.MSFTDEFINT.022 | OperatingSystemDrives.8 | Choose how BitLocker-protected operating system drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for operating system drives is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.023 | OperatingSystemDrives.9 | Choose how BitLocker-protected operating system drives can be recovered: Save BitLocker recovery information to AD DS for operating system drives is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.024 | OperatingSystemDrives.10 | Choose how BitLocker-protected operating system drives can be recovered: Configure user storage of BitLocker recovery information is set to Enabled: Allow 48-digit recovery password | Medium |
| MP.JL.MSFTDEFINT.025 | OperatingSystemDrives.11 | Enable use of BitLocker authentication requiring preboot keyboard input on slates is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.026 | OperatingSystemDrives.12 | Enforce drive encryption type on operating system drives is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.027 | OperatingSystemDrives.13 | Enforce drive encryption type on operating system drives: Select the encryption type is set to Enabled: Used Space Only encryption | Medium |
| MP.JL.MSFTDEFINT.028 | OperatingSystemDrives.14 | Require additional authentication at startup is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.029 | OperatingSystemDrives.15 | Require additional authentication at startup: Configure TPM startup key and PIN is set to Enabled: Do not allow startup key and PIN with TPM | Medium |
| MP.JL.MSFTDEFINT.030 | OperatingSystemDrives.16 | Require additional authentication at startup: Configure TPM startup is set to Enabled: Allow TPM | Medium |
| MP.JL.MSFTDEFINT.031 | OperatingSystemDrives.17 | Require additional authentication at startup: Allow BitLocker without a compatible TPM (requires a password or a startup key on a USB flash drive) is set to Enabled: False | Medium |
| MP.JL.MSFTDEFINT.032 | OperatingSystemDrives.18 | Require additional authentication at startup: Configure TPM startup PIN is set to Enabled: Allow startup PIN with TPM | Medium |
| MP.JL.MSFTDEFINT.033 | OperatingSystemDrives.19 | Require additional authentication at startup: Configure TPM startup key is set to Enabled: Do not allow startup key with TPM | Medium |
| MP.JL.MSFTDEFINT.034 | RemovableDataDrives.1 | Control use of BitLocker on removable drives is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.035 | RemovableDataDrives.2 | Control use of BitLocker on removable drives: Allow users to apply BitLocker protection on removable data drives is set to Enabled: True | Medium |
| MP.JL.MSFTDEFINT.036 | RemovableDataDrives.3 | Control use of BitLocker on removable drives: Allow users to suspend and decrypt BitLocker protection on removable data drives is set to Enabled: False | Medium |
| MP.JL.MSFTDEFINT.037 | RemovableDataDrives.4 | Deny write access to removable drives not protected by BitLocker is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.038 | RemovableDataDrives.5 | Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization is set to Enabled: False | Medium |
| MP.JL.MSFTDEFINT.039 | BitLockerDriveEncryption.1 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later) is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.040 | BitLockerDriveEncryption.2 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for removable data drives is set to Enabled: AES-CBC 128-bit  (default) | Medium |
| MP.JL.MSFTDEFINT.041 | BitLockerDriveEncryption.3 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for operating system drives is set to Enabled: XTS-AES 128-bit (default) | Medium |
| MP.JL.MSFTDEFINT.042 | BitLockerDriveEncryption.4 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for fixed data drives is set to Enabled: XTS-AES 128-bit (default) | Medium |
| MP.JL.MSFTDEFINT.043 | FileExplorer.1 | Configure Windows Defender SmartScreen is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.044 | FileExplorer.2 | Configure Windows Defender SmartScreen: Pick one of the following settings is set to Enabled: Warn and prevent bypass | Medium |
| MP.JL.MSFTDEFINT.045 | InternetExplorer.1 | Prevent bypassing SmartScreen Filter warnings about files that are not commonly downloaded from the Internet is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.046 | InternetExplorer.2 | Prevent bypassing SmartScreen Filter warnings about files that are not commonly downloaded from the Internet (User) is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.047 | InternetExplorer.3 | Prevent managing SmartScreen Filter is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.048 | InternetExplorer.4 | Prevent managing SmartScreen Filter: Select SmartScreen Filter mode is set to Enabled: On | Medium |
| MP.JL.MSFTDEFINT.049 | BitLocker.1 | Allow Warning For Other Disk Encryption is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.050 | BitLocker.2 | Configure Recovery Password Rotation is set to Refresh on for both Entra ID-joined and hybrid-joined devices | Medium |
| MP.JL.MSFTDEFINT.051 | BitLocker.3 | Require Device Encryption is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.052 | Defender.1 | Allow Archive Scanning is set to Allowed. Scans the archive files. | Medium |
| MP.JL.MSFTDEFINT.053 | Defender.2 | Allow Behavior Monitoring is set to Allowed. Turns on real-time behavior monitoring. | Medium |
| MP.JL.MSFTDEFINT.054 | Defender.3 | Allow Cloud Protection is set to Allowed. Turns on Cloud Protection. | Medium |
| MP.JL.MSFTDEFINT.055 | Defender.4 | Allow Email Scanning is set to Allowed. Turns on email scanning. | Medium |
| MP.JL.MSFTDEFINT.056 | Defender.5 | Allow Full Scan Removable Drive Scanning is set to Allowed. Scans removable drives. | Medium |
| MP.JL.MSFTDEFINT.057 | Defender.6 | Allow On Access Protection is set to Allowed. | Medium |
| MP.JL.MSFTDEFINT.058 | Defender.7 | Allow Realtime Monitoring is set to Allowed. Turns on and runs the real-time monitoring service. | Medium |
| MP.JL.MSFTDEFINT.059 | Defender.8 | Allow Scanning Network Files is set to Allowed. Scans network files. | Medium |
| MP.JL.MSFTDEFINT.060 | Defender.9 | Allow scanning of all downloaded files and attachments is set to Allowed. | Medium |
| MP.JL.MSFTDEFINT.061 | Defender.10 | Allow Script Scanning is set to Allowed. | Medium |
| MP.JL.MSFTDEFINT.062 | Defender.11 | Allow User UI Access is set to Allowed. Lets users access UI. | Medium |
| MP.JL.MSFTDEFINT.063 | Defender.12 | Block execution of potentially obfuscated scripts is set to Block | Medium |
| MP.JL.MSFTDEFINT.064 | Defender.13 | Block Win32 API calls from Office macros is set to Block | Medium |
| MP.JL.MSFTDEFINT.065 | Defender.14 | Block executable files from running unless they meet a prevalence, age, or trusted list criterion is set to Block | Medium |
| MP.JL.MSFTDEFINT.066 | Defender.15 | Block Office communication application from creating child processes is set to Block | Medium |
| MP.JL.MSFTDEFINT.067 | Defender.16 | Block all Office applications from creating child processes is set to Block | Medium |
| MP.JL.MSFTDEFINT.068 | Defender.17 | Block Adobe Reader from creating child processes is set to Block | Medium |
| MP.JL.MSFTDEFINT.069 | Defender.18 | Block credential stealing from the Windows local security authority subsystem is set to Block | Medium |
| MP.JL.MSFTDEFINT.070 | Defender.19 | Block JavaScript or VBScript from launching downloaded executable content is set to Block | Medium |
| MP.JL.MSFTDEFINT.071 | Defender.20 | Block Webshell creation for Servers is set to Block | Medium |
| MP.JL.MSFTDEFINT.072 | Defender.21 | Block untrusted and unsigned processes that run from USB is set to Block | Medium |
| MP.JL.MSFTDEFINT.073 | Defender.22 | Block persistence through WMI event subscription is set to Audit | Medium |
| MP.JL.MSFTDEFINT.074 | Defender.23 | Block use of copied or impersonated system tools is set to Block | Medium |
| MP.JL.MSFTDEFINT.075 | Defender.24 | Block abuse of exploited vulnerable signed drivers (Device) is set to Block | Medium |
| MP.JL.MSFTDEFINT.076 | Defender.25 | Block process creations originating from PSExec and WMI commands is set to Audit | Medium |
| MP.JL.MSFTDEFINT.077 | Defender.26 | Block Office applications from creating executable content is set to Block | Medium |
| MP.JL.MSFTDEFINT.078 | Defender.27 | Block Office applications from injecting code into other processes is set to Block | Medium |
| MP.JL.MSFTDEFINT.079 | Defender.28 | Block rebooting machine in Safe Mode is set to Block | Medium |
| MP.JL.MSFTDEFINT.080 | Defender.29 | Use advanced protection against ransomware is set to Block | Medium |
| MP.JL.MSFTDEFINT.081 | Defender.30 | Block executable content from email client and webmail is set to Block | Medium |
| MP.JL.MSFTDEFINT.082 | Defender.31 | Check For Signatures Before Running Scan is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.083 | Defender.32 | Cloud Block Level is set to High | Medium |
| MP.JL.MSFTDEFINT.084 | Defender.33 | Cloud Extended Timeout is set to 50 | Medium |
| MP.JL.MSFTDEFINT.085 | Defender.34 | Disable Local Admin Merge is set to Enable Local Admin Merge | Medium |
| MP.JL.MSFTDEFINT.086 | Defender.35 | Enable Network Protection is set to Enabled (block mode) | Medium |
| MP.JL.MSFTDEFINT.087 | Defender.36 | Hide Exclusions From Local Admins is set to If you enable this setting, local admins will no longer be able to see the exclusion list in Windows Security App or via PowerShell. | Medium |
| MP.JL.MSFTDEFINT.088 | Defender.37 | Hide Exclusions From Local Users is set to If you enable this setting, local users will no longer be able to see the exclusion list in Windows Security App or via PowerShell. | Medium |
| MP.JL.MSFTDEFINT.089 | Defender.38 | Oobe Enable Rtp And Sig Update is set to If you enable this setting, real-time protection and Security Intelligence Updates are enabled during OOBE. | Medium |
| MP.JL.MSFTDEFINT.090 | Defender.39 | PUA Protection is set to PUA Protection on. Detected items are blocked. They will show in history along with other threats. | Medium |
| MP.JL.MSFTDEFINT.091 | Defender.40 | Real Time Scan Direction is set to Monitor all files (bi-directional). | Medium |
| MP.JL.MSFTDEFINT.092 | Defender.41 | Scan Parameter is set to Quick scan | Medium |
| MP.JL.MSFTDEFINT.093 | Defender.42 | Schedule Quick Scan Time is set to 120 | Medium |
| MP.JL.MSFTDEFINT.094 | Defender.43 | Schedule Scan Day is set to Every day | Medium |
| MP.JL.MSFTDEFINT.095 | Defender.44 | Schedule Scan Time is set to 120 | Medium |
| MP.JL.MSFTDEFINT.096 | Defender.45 | Signature Update Interval is set to 4 | Medium |
| MP.JL.MSFTDEFINT.097 | Defender.46 | Submit Samples Consent is set to Send all samples automatically. | Medium |
| MP.JL.MSFTDEFINT.098 | DeviceGuard.1 | Credential Guard is set to (Enabled with UEFI lock) Turns on Credential Guard with UEFI lock. | Medium |
| MP.JL.MSFTDEFINT.099 | DmaGuard.1 | Device Enumeration Policy is set to Block all (Most restrictive) | Medium |
| MP.JL.MSFTDEFINT.100 | Firewall.1 | Certificate revocation list verification is set to None | Medium |
| MP.JL.MSFTDEFINT.101 | Firewall.2 | Disable Stateful Ftp is set to True | Medium |
| MP.JL.MSFTDEFINT.102 | Firewall.3 | Enable Domain Network Firewall is set to True | Medium |
| MP.JL.MSFTDEFINT.103 | Firewall.4 | Enable Domain Network Firewall: Allow Local Ipsec Policy Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.104 | Firewall.5 | Enable Domain Network Firewall: Disable Stealth Mode is set to True: False | Medium |
| MP.JL.MSFTDEFINT.105 | Firewall.6 | Enable Domain Network Firewall: Disable Inbound Notifications is set to True: True | Medium |
| MP.JL.MSFTDEFINT.106 | Firewall.7 | Enable Domain Network Firewall: Disable Unicast Responses To Multicast Broadcast is set to True: False | Medium |
| MP.JL.MSFTDEFINT.107 | Firewall.8 | Enable Domain Network Firewall: Global Ports Allow User Pref Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.108 | Firewall.9 | Enable Domain Network Firewall: Disable Stealth Mode Ipsec Secured Packet Exemption is set to True: True | Medium |
| MP.JL.MSFTDEFINT.109 | Firewall.10 | Enable Domain Network Firewall: Allow Local Policy Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.110 | Firewall.11 | Enable Packet Queue is set to Disabled | Medium |
| MP.JL.MSFTDEFINT.111 | Firewall.12 | Enable Private Network Firewall is set to True | Medium |
| MP.JL.MSFTDEFINT.112 | Firewall.13 | Enable Private Network Firewall: Default Inbound Action for Private Profile is set to True: Block | Medium |
| MP.JL.MSFTDEFINT.113 | Firewall.14 | Enable Private Network Firewall: Disable Unicast Responses To Multicast Broadcast is set to True: False | Medium |
| MP.JL.MSFTDEFINT.114 | Firewall.15 | Enable Private Network Firewall: Disable Stealth Mode is set to True: False | Medium |
| MP.JL.MSFTDEFINT.115 | Firewall.16 | Enable Private Network Firewall: Global Ports Allow User Pref Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.116 | Firewall.17 | Enable Private Network Firewall: Allow Local Ipsec Policy Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.117 | Firewall.18 | Enable Private Network Firewall: Disable Stealth Mode Ipsec Secured Packet Exemption is set to True: True | Medium |
| MP.JL.MSFTDEFINT.118 | Firewall.19 | Enable Private Network Firewall: Disable Inbound Notifications is set to True: True | Medium |
| MP.JL.MSFTDEFINT.119 | Firewall.20 | Enable Private Network Firewall: Allow Local Policy Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.120 | Firewall.21 | Enable Private Network Firewall: Default Outbound Action is set to True: Allow | Medium |
| MP.JL.MSFTDEFINT.121 | Firewall.22 | Enable Private Network Firewall: Auth Apps Allow User Pref Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.122 | Firewall.23 | Enable Public Network Firewall is set to True | Medium |
| MP.JL.MSFTDEFINT.123 | Firewall.24 | Enable Public Network Firewall: Disable Stealth Mode is set to True: False | Medium |
| MP.JL.MSFTDEFINT.124 | Firewall.25 | Enable Public Network Firewall: Default Outbound Action is set to True: Allow | Medium |
| MP.JL.MSFTDEFINT.125 | Firewall.26 | Enable Public Network Firewall: Disable Inbound Notifications is set to True: True | Medium |
| MP.JL.MSFTDEFINT.126 | Firewall.27 | Enable Public Network Firewall: Disable Stealth Mode Ipsec Secured Packet Exemption is set to True: True | Medium |
| MP.JL.MSFTDEFINT.127 | Firewall.28 | Enable Public Network Firewall: Allow Local Policy Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.128 | Firewall.29 | Enable Public Network Firewall: Auth Apps Allow User Pref Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.129 | Firewall.30 | Enable Public Network Firewall: Default Inbound Action for Public Profile is set to True: Block | Medium |
| MP.JL.MSFTDEFINT.130 | Firewall.31 | Enable Public Network Firewall: Disable Unicast Responses To Multicast Broadcast is set to True: False | Medium |
| MP.JL.MSFTDEFINT.131 | Firewall.32 | Enable Public Network Firewall: Global Ports Allow User Pref Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.132 | Firewall.33 | Enable Public Network Firewall: Allow Local Ipsec Policy Merge is set to True: True | Medium |
| MP.JL.MSFTDEFINT.133 | Firewall.34 | Preshared Key Encoding is set to UTF8 | Medium |
| MP.JL.MSFTDEFINT.134 | Firewall.35 | Security association idle time is set to 300 | Medium |
| MP.JL.MSFTDEFINT.135 | SmartScreen.1 | Configure Microsoft Defender SmartScreen is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.136 | SmartScreen.2 | Configure Microsoft Defender SmartScreen to block potentially unwanted apps is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.137 | SmartScreen.3 | Enable Microsoft Defender SmartScreen DNS requests is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.138 | SmartScreen.4 | Enable new SmartScreen library (obsolete) is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.139 | SmartScreen.5 | Force Microsoft Defender SmartScreen checks on downloads from trusted sources is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.140 | SmartScreen.6 | Prevent bypassing Microsoft Defender SmartScreen prompts for sites is set to Enabled | Medium |
| MP.JL.MSFTDEFINT.141 | SmartScreen.7 | Prevent bypassing of Microsoft Defender SmartScreen warnings about downloads is set to Enabled | Medium |
