# ASD Blueprint for Secure Cloud - Windows Hardening

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [ASD Blueprint for Secure Cloud - Windows Hardening (September 2025)](https://www.cyber.gov.au/publication/hardening-microsoft-windows-11-workstations) [ASD Blueprint for Secure Cloud - GitHub Repository](https://github.com/ASD-Blueprint/ASD-Blueprint-for-Secure-Cloud) v1.3.6. One test per setting; tests are numbered in the order they were added (MP.JL.ASDW11INT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/asd-win11-intune
    Connect-Maester
    Invoke-Maester -Pack JL.ASDW11INT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./asd-win11-intune | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/asd-win11int.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## asd-win11-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.ASDW11INT.001 | AttackSurfaceReduction.1 | Configure Attack Surface Reduction rules is set to Enabled: the 16 ASD rules in Block mode | High |
| MP.JL.ASDW11INT.002 | CredentialProtection.1 | Interactive Logon Number Of Previous Logons To Cache is set to 1 | High |
| MP.JL.ASDW11INT.003 | CredentialProtection.2 | Network Access Do Not Allow Storage Of Passwords And Credentials For Network Authentication is set to 1 | High |
| MP.JL.ASDW11INT.004 | CredentialProtection.3 | WDigest Authentication (disabling may require KB2871997) is set to Disabled | High |
| MP.JL.ASDW11INT.005 | CredentialProtection.4.1 | Enable Virtualization Based Security is set to enable virtualization based security. | High |
| MP.JL.ASDW11INT.006 | CredentialProtection.4.2 | Require Platform Security Features is set to Turns on VBS with Secure Boot and direct memory access (DMA). DMA requires hardware support. | High |
| MP.JL.ASDW11INT.007 | CredentialProtection.4.3 | Hypervisor Enforced Code Integrity is set to (Enabled with UEFI lock) Turns on Hypervisor-Protected Code Integrity with UEFI lock. | High |
| MP.JL.ASDW11INT.008 | CredentialProtection.4.4 | Require UEFI Memory Attributes Table is set to Require UEFI Memory Attributes Table | High |
| MP.JL.ASDW11INT.009 | CredentialProtection.4.5 | Credential Guard is set to (Enabled with UEFI lock) Turns on Credential Guard with UEFI lock. | High |
| MP.JL.ASDW11INT.010 | CredentialProtection.4.6 | Configure System Guard Launch is set to Unmanaged Enables Secure Launch if supported by hardware | High |
| MP.JL.ASDW11INT.011 | CredentialProtection.4.7 | Turn On Virtualization Based Security: Kernel-mode Hardware-enforced Stack Protection is set to Enabled in enforcement mode | High |
| MP.JL.ASDW11INT.012 | CredentialProtection.5 | Allow Custom SSPs and APs to be loaded into LSASS is set to Disabled | High |
| MP.JL.ASDW11INT.013 | CredentialProtection.6 | Configure Lsa Protected Process is set to Enabled with UEFI lock. LSA will run as protected process and this configuration is UEFI locked. | High |
| MP.JL.ASDW11INT.014 | ControlledFolderAccess.1 | Configure allowed applications is set to Enabled: <organisation defined> | High |
| MP.JL.ASDW11INT.015 | ControlledFolderAccess.2 | Enable Controlled Folder Access is set to Enabled | High |
| MP.JL.ASDW11INT.016 | ControlledFolderAccess.3 | Configure protected folders is set to Enabled: <organisation defined> | High |
| MP.JL.ASDW11INT.017 | CredentialEntry.1 | Do not display network selection UI is set to Enabled | High |
| MP.JL.ASDW11INT.018 | CredentialEntry.2 | Enumerate local users on domain-joined computers is set to Disabled | High |
| MP.JL.ASDW11INT.019 | CredentialEntry.3 | Do not display the password reveal button is set to Enabled | High |
| MP.JL.ASDW11INT.020 | CredentialEntry.4 | Enumerate administrator accounts on elevation is set to Disabled | High |
| MP.JL.ASDW11INT.021 | CredentialEntry.5 | Require trusted path for credential entry is set to Enabled | High |
| MP.JL.ASDW11INT.022 | CredentialEntry.6 | Disable or enable software Secure Attention Sequence is set to Disabled | High |
| MP.JL.ASDW11INT.023 | CredentialEntry.7 | Configure the transmission of the user's password in the content of MPR notifications sent by winlogon. is set to Disabled | High |
| MP.JL.ASDW11INT.024 | CredentialEntry.8 | Sign-in and lock last interactive user automatically after a restart is set to Disabled | High |
| MP.JL.ASDW11INT.025 | CredentialEntry.9 | Interactive Logon Do Not Require CTRLALTDEL is set to Disabled | High |
| MP.JL.ASDW11INT.026 | EarlyLaunchAntimalware.1 | Boot-Start Driver Initialization Policy: Choose the boot-start drivers that can be initialized is set to Enabled: Good, unknown and bad but critical | High |
| MP.JL.ASDW11INT.027 | ElevatingPrivileges.1 | User Account Control Use Admin Approval Mode is set to Enable | High |
| MP.JL.ASDW11INT.028 | ElevatingPrivileges.2 | User Account Control Behavior Of The Elevation Prompt For Administrators is set to Prompt for credentials on the secure desktop | High |
| MP.JL.ASDW11INT.029 | ElevatingPrivileges.3 | User Account Control Behavior Of The Elevation Prompt For Standard Users is set to Automatically deny elevation requests | High |
| MP.JL.ASDW11INT.030 | ElevatingPrivileges.4 | User Account Control Detect Application Installations And Prompt For Elevation is set to Enable | High |
| MP.JL.ASDW11INT.031 | ElevatingPrivileges.5 | User Account Control Only Elevate UI Access Applications That Are Installed In Secure Locations is set to Enabled: Application runs with UIAccess integrity only if it resides in secure location. | High |
| MP.JL.ASDW11INT.032 | ElevatingPrivileges.6 | User Account Control Run All Administrators In Admin Approval Mode is set to Enabled | High |
| MP.JL.ASDW11INT.033 | ElevatingPrivileges.7 | User Account Control Virtualize File And Registry Write Failures To Per User Locations is set to Enabled | High |
| MP.JL.ASDW11INT.034 | ExploitProtection.1 | Use a common set of exploit protection settings is set to Enabled: <organisation defined> | High |
| MP.JL.ASDW11INT.035 | ExploitProtection.2 | Disallow Exploit Protection Override is set to (Enable) Local users cannot make changes in the exploit protection settings area. | High |
| MP.JL.ASDW11INT.036 | ExploitProtection.3 | Turn off Data Execution Prevention for Explorer is set to Disabled | High |
| MP.JL.ASDW11INT.037 | ExploitProtection.4 | Enable Structured Exception Handling Overwrite Protection (SEHOP) is set to Enabled | High |
| MP.JL.ASDW11INT.038 | LocalAdministratorAccounts.1 | Accounts Enable Administrator Account Status is set to Enable | High |
| MP.JL.ASDW11INT.039 | LocalAdministratorAccounts.2 | Backup Directory is set to Backup the password to Microsoft Entra ID or Active Directory | High |
| MP.JL.ASDW11INT.040 | LocalAdministratorAccounts.3 | Enable password encryption is set to Enabled | High |
| MP.JL.ASDW11INT.041 | LocalAdministratorAccounts.4 | Name of administrator account to manage is set to Disabled | High |
| MP.JL.ASDW11INT.042 | LocalAdministratorAccounts.5.1 | Password Complexity is set to Large letters + small letters | High |
| MP.JL.ASDW11INT.043 | LocalAdministratorAccounts.5.2 | Password Length is at least 30 | High |
| MP.JL.ASDW11INT.044 | LocalAdministratorAccounts.5.3 | Password Age Days is at most 365 | High |
| MP.JL.ASDW11INT.045 | LocalAdministratorAccounts.6 | Apply UAC restrictions to local accounts on network logons is set to Enabled | High |
| MP.JL.ASDW11INT.046 | MultiFactorAuthentication.1 | Expiration is set to 365 | High |
| MP.JL.ASDW11INT.047 | MultiFactorAuthentication.2 | Minimum PIN Length is at least 6 | High |
| MP.JL.ASDW11INT.048 | MultiFactorAuthentication.3 | Facial Features Use Enhanced Anti Spoofing is set to true | High |
| MP.JL.ASDW11INT.049 | MultiFactorAuthentication.4.1 | Require Security Device is set to true | High |
| MP.JL.ASDW11INT.050 | MultiFactorAuthentication.4.2 | Restrict use of TPM 1.2 is set to Enabled | High |
| MP.JL.ASDW11INT.051 | MultiFactorAuthentication.5 | Allow Use of Biometrics is set to True | High |
| MP.JL.ASDW11INT.052 | MultiFactorAuthentication.6 | Use Windows Hello For Business (Device) is set to true | High |
| MP.JL.ASDW11INT.053 | OperatingSystemPatching.1.1 | Allow Auto Update is set to Auto install and restart at a specified time. The IT specifies the installation day and time. If no day and time are specified, the default is 3 AM daily. Automatic installation happens at this time and device restart happens after a 15-minute countdown. If the user is logged in when Windows is ready to restart, the user can interrupt the 15-minute countdown to delay the restart. | High |
| MP.JL.ASDW11INT.054 | OperatingSystemPatching.1.2 | Scheduled Install Day is set to Every day | High |
| MP.JL.ASDW11INT.055 | OperatingSystemPatching.1.3 | Configure Automatic Updates: Scheduled install time is set to <organisation defined> | High |
| MP.JL.ASDW11INT.056 | OperatingSystemPatching.1.4 | Allow MU Update Service is set to Allowed. Accepts updates received through Microsoft Update. | High |
| MP.JL.ASDW11INT.057 | OperatingSystemPatching.2 | Block "Pause Updates" ability is set to Block | High |
| MP.JL.ASDW11INT.058 | OperatingSystemPatching.3 | Set Disable UXWU Access is set to Disabled | High |
| MP.JL.ASDW11INT.059 | OperatingSystemPatching.4 | Specify intranet Microsoft update service location is set to Enabled: <server:port> | High |
| MP.JL.ASDW11INT.060 | MeasuredBoot.1 | Measured Boot is set to Used on workstations that support it | High |
| MP.JL.ASDW11INT.061 | SecureBoot.1 | Secure Boot is set to Enabled in the UEFI | High |
| MP.JL.ASDW11INT.062 | AccountLockoutPolicy.1 | Account Lockout Policy sets AccountLockoutDuration to 0 | Medium |
| MP.JL.ASDW11INT.063 | AccountLockoutPolicy.2 | Account Lockout Policy sets AccountLockoutThreshold to 5 | Medium |
| MP.JL.ASDW11INT.064 | AccountLockoutPolicy.3 | Allow Administrator Lockout is set to 1 | Medium |
| MP.JL.ASDW11INT.065 | AccountLockoutPolicy.4 | Account Lockout Policy sets ResetAccountLockoutCounterAfter to 15 | Medium |
| MP.JL.ASDW11INT.066 | AnonymousConnections.1 | Enable Insecure Guest Logons is set to Disabled | Medium |
| MP.JL.ASDW11INT.067 | AnonymousConnections.2 | Network Access Allow Anonymous SID Or Name Translation is set to Disable | Medium |
| MP.JL.ASDW11INT.068 | AnonymousConnections.3 | Network Access Do Not Allow Anonymous Enumeration Of SAM Accounts is set to Enabled | Medium |
| MP.JL.ASDW11INT.069 | AnonymousConnections.4 | Network Access Do Not Allow Anonymous Enumeration Of Sam Accounts And Shares is set to Enabled | Medium |
| MP.JL.ASDW11INT.070 | AnonymousConnections.5 | Network Access Let Everyone Permissions Apply To Anonymous Users is set to 0 | Medium |
| MP.JL.ASDW11INT.071 | AnonymousConnections.6 | Network Access Restrict Anonymous Access To Named Pipes And Shares is set to Enable | Medium |
| MP.JL.ASDW11INT.072 | AnonymousConnections.8 | Network Security Allow Local System NULL Session Fallback is set to 0 | Medium |
| MP.JL.ASDW11INT.073 | AntivirusSoftware.1 | PUA Protection is set to PUA Protection on. Detected items are blocked. They will show in history along with other threats. | Medium |
| MP.JL.ASDW11INT.074 | AntivirusSoftware.2 | Configure local administrator merge behavior for lists is set to Disabled | Medium |
| MP.JL.ASDW11INT.075 | AntivirusSoftware.3 | Hide Exclusions From Local Admins is set to If you enable this setting, local admins will no longer be able to see the exclusion list in Windows Security App or via PowerShell. | Medium |
| MP.JL.ASDW11INT.076 | AntivirusSoftware.4 | Turn off Microsoft Defender Antivirus is set to Disabled | Medium |
| MP.JL.ASDW11INT.077 | AntivirusSoftware.5 | Turn off routine remediation is set to Disabled | Medium |
| MP.JL.ASDW11INT.078 | AntivirusSoftware.6 | Configure local setting override for reporting to Microsoft MAPS is set to Disabled | Medium |
| MP.JL.ASDW11INT.079 | AntivirusSoftware.7 | Configure the 'Block at First Sight' feature is set to Enabled | Medium |
| MP.JL.ASDW11INT.080 | AntivirusSoftware.8 | Join Microsoft MAPS: Join Microsoft MAPS is set to Enabled: Advanced MAPS | Medium |
| MP.JL.ASDW11INT.081 | AntivirusSoftware.9 | Submit Samples Consent is set to Send all samples automatically. | Medium |
| MP.JL.ASDW11INT.082 | AntivirusSoftware.10 | Cloud Extended Timeout is set to 50 | Medium |
| MP.JL.ASDW11INT.083 | AntivirusSoftware.11 | Enable file hash computation feature is set to Enabled | Medium |
| MP.JL.ASDW11INT.084 | AntivirusSoftware.12 | Cloud Block Level is set to High or High Plus | Medium |
| MP.JL.ASDW11INT.085 | AntivirusSoftware.13 | Configure removal of items from Quarantine folder is set to Disabled | Medium |
| MP.JL.ASDW11INT.086 | AntivirusSoftware.14 | Monitor file and program activity on your computer is set to Enabled | Medium |
| MP.JL.ASDW11INT.087 | AntivirusSoftware.15 | Scan all downloaded files and attachments is set to Enabled | Medium |
| MP.JL.ASDW11INT.088 | AntivirusSoftware.16 | Turn off real-time protection is set to Disabled | Medium |
| MP.JL.ASDW11INT.089 | AntivirusSoftware.17 | Turn on behavior monitoring is set to Enabled | Medium |
| MP.JL.ASDW11INT.090 | AntivirusSoftware.18 | Turn on process scanning whenever real-time protection is enabled is set to Enabled | Medium |
| MP.JL.ASDW11INT.091 | AntivirusSoftware.19 | Allow Script Scanning is set to Allowed. | Medium |
| MP.JL.ASDW11INT.092 | AntivirusSoftware.20 | Allow users to pause scan is set to Disabled | Medium |
| MP.JL.ASDW11INT.093 | AntivirusSoftware.21 | Check For Signatures Before Running Scan is set to Enabled | Medium |
| MP.JL.ASDW11INT.094 | AntivirusSoftware.22 | Scan archive files is set to Enabled | Medium |
| MP.JL.ASDW11INT.095 | AntivirusSoftware.23 | Scan packed executables is set to Enabled | Medium |
| MP.JL.ASDW11INT.096 | AntivirusSoftware.24 | Scan removable drives is set to Enabled | Medium |
| MP.JL.ASDW11INT.097 | AntivirusSoftware.25 | Turn on e-mail scanning is set to Enabled | Medium |
| MP.JL.ASDW11INT.098 | AntivirusSoftware.26 | Turn on heuristics is set to Enabled | Medium |
| MP.JL.ASDW11INT.099 | AttachmentManager.1 | Do not preserve zone information in file attachments (User) is set to Disabled | Medium |
| MP.JL.ASDW11INT.100 | AttachmentManager.2 | Hide mechanisms to remove zone information (User) is set to Enabled | Medium |
| MP.JL.ASDW11INT.101 | AuditEventManagement.1 | Include command line in process creation events is set to Enabled | Medium |
| MP.JL.ASDW11INT.102 | AuditEventManagement.2 | Configure Windows NTP Client is set to Enabled: NtpServer <organisation defined> | Medium |
| MP.JL.ASDW11INT.103 | AuditEventManagement.3 | Specify the maximum log file size (KB): Maximum Log Size (KB) is set to Enabled: 65536 | Medium |
| MP.JL.ASDW11INT.104 | AuditEventManagement.4 | Specify the maximum log file size (KB): Maximum Log Size (KB) is set to Enabled: 2097152 | Medium |
| MP.JL.ASDW11INT.105 | AuditEventManagement.5 | Specify the maximum log file size (KB): Maximum Log Size (KB) is set to Enabled: 65536 | Medium |
| MP.JL.ASDW11INT.106 | AuditEventManagement.6 | Manage Auditing And Security Log is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.107 | AuditEventManagement.7 | Account Management Audit Computer Account Management is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.108 | AuditEventManagement.8 | Account Management Audit Other Account Management Events is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.109 | AuditEventManagement.9 | Audit Security Group Management is set to Success+Failure | Medium |
| MP.JL.ASDW11INT.110 | AuditEventManagement.10 | Audit User Account Management is set to Success+Failure | Medium |
| MP.JL.ASDW11INT.111 | AuditEventManagement.11 | Detailed Tracking Audit Process Creation is set to Success | Medium |
| MP.JL.ASDW11INT.112 | AuditEventManagement.12 | Detailed Tracking Audit Process Termination is set to Success | Medium |
| MP.JL.ASDW11INT.113 | AuditEventManagement.13 | Account Logon Logoff Audit Account Lockout is set to Failure | Medium |
| MP.JL.ASDW11INT.114 | AuditEventManagement.14 | Account Logon Logoff Audit Group Membership is set to Success | Medium |
| MP.JL.ASDW11INT.115 | AuditEventManagement.15 | Account Logon Logoff Audit Logoff is set to Success | Medium |
| MP.JL.ASDW11INT.116 | AuditEventManagement.16 | Account Logon Logoff Audit Logon is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.117 | AuditEventManagement.17 | Audit Other Logon Logoff Events is set to Success+Failure | Medium |
| MP.JL.ASDW11INT.118 | AuditEventManagement.18 | Audit Special Logon is set to Success+Failure | Medium |
| MP.JL.ASDW11INT.119 | AuditEventManagement.19 | Audit File Share Access is set to Success+Failure | Medium |
| MP.JL.ASDW11INT.120 | AuditEventManagement.20 | Object Access Audit File System is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.121 | AuditEventManagement.21 | Object Access Audit Kernel Object is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.122 | AuditEventManagement.22 | Object Access Audit Other Object Access Events is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.123 | AuditEventManagement.23 | Object Access Audit Registry is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.124 | AuditEventManagement.24 | Audit Changes to Audit Policy is set to Success+Failure | Medium |
| MP.JL.ASDW11INT.125 | AuditEventManagement.25 | Policy Change Audit Other Policy Change Events is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.126 | AuditEventManagement.26 | System Audit System Integrity is set to Success+ Failure | Medium |
| MP.JL.ASDW11INT.127 | AuditEventManagement.27 | Audit Force Audit Policy Subcategory Settings To Override Audit Policy Category Settings is set to 1 | Medium |
| MP.JL.ASDW11INT.128 | AuditEventManagement.28 | Change System Time is set to BUILTIN\Administrators, NT AUTHORITY\LOCAL SERVICE | Medium |
| MP.JL.ASDW11INT.129 | AutoplayAndAutoRun.1 | Disallow Autoplay for non-volume devices is set to Enabled | Medium |
| MP.JL.ASDW11INT.130 | AutoplayAndAutoRun.2 | Set the default behavior for AutoRun: Default AutoRun Behavior is set to Enabled: Do not execute any autorun commands | Medium |
| MP.JL.ASDW11INT.131 | AutoplayAndAutoRun.3 | Turn off Autoplay: Turn off Autoplay on is set to Enabled: All drives | Medium |
| MP.JL.ASDW11INT.132 | BridgingNetworks.1 | Prohibit use of Internet Connection Sharing on your DNS domain network is set to Enabled | Medium |
| MP.JL.ASDW11INT.133 | BridgingNetworks.2 | Prohibit connection to non-domain networks when connected to domain authenticated network is set to Enabled | Medium |
| MP.JL.ASDW11INT.134 | BridgingNetworks.3 | Minimize the number of simultaneous connections to the Internet or a Windows Domain: Minimize Policy Options is set to Enabled: 3 = Prevent Wi-Fi when on Ethernet | Medium |
| MP.JL.ASDW11INT.135 | BuiltInGuestAccounts.1 | Accounts Enable Guest Account Status is set to Disable | Medium |
| MP.JL.ASDW11INT.136 | CdBurnerAccess.1 | Remove CD Burning features (User) is set to Enabled | Medium |
| MP.JL.ASDW11INT.137 | CommandPrompt.1 | Prevent access to the command prompt (User): Disable the command prompt script processing also? (User) is set to Enabled: Yes | Medium |
| MP.JL.ASDW11INT.138 | DirectMemoryAccess.1 | Prevent installation of devices that match any of these device IDs: Also apply to matching devices that are already installed., Prevented device IDs is set to Enabled: True, PCI\CC_0C0010, PCI\CC_0C0A | Medium |
| MP.JL.ASDW11INT.139 | DirectMemoryAccess.2 | Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed., Prevented Classes is set to Enabled: True, {d48179be-ec20-11d1-b6b8-00c04fa372a7} | Medium |
| MP.JL.ASDW11INT.140 | DirectMemoryAccess.3 | Device Enumeration Policy is set to Block all (Most restrictive) | Medium |
| MP.JL.ASDW11INT.141 | DriveEncryption.1 | Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later): Select the encryption method for operating system drives, Select the encryption method for fixed data drives, Select the encryption method for removable data drives is set to Enabled: XTS-AES 128-bit (default), XTS-AES 128-bit (default), XTS-AES 128-bit | Medium |
| MP.JL.ASDW11INT.142 | DriveEncryption.2 | Disable new DMA devices when this computer is locked is set to Enabled | Medium |
| MP.JL.ASDW11INT.143 | DriveEncryption.3 | Prevent memory overwrite on restart is set to Disabled | Medium |
| MP.JL.ASDW11INT.144 | DriveEncryption.4 | Choose how BitLocker-protected fixed drives can be recovered: Configure user storage of BitLocker recovery information, FDVRecoveryKeyUsageDropDown_Name, Allow data recovery agent, Omit recovery options from the BitLocker setup wizard, Save BitLocker recovery information to AD DS for fixed data drives, Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives, Configure storage of BitLocker recovery information to AD DS is set to Enabled: Allow 48-digit recovery password, Allow 256-bit recovery key, True, True, True, True, Backup recovery passwords and key packages | Medium |
| MP.JL.ASDW11INT.145 | DriveEncryption.5 | Configure use of passwords for fixed data drives is set to Enabled: require password, require complexity, minimum length 15 | Medium |
| MP.JL.ASDW11INT.146 | DriveEncryption.6 | Deny write access to fixed drives not protected by BitLocker is set to Enabled | Medium |
| MP.JL.ASDW11INT.147 | DriveEncryption.7 | Enforce drive encryption type on fixed data drives: Select the encryption type is set to Enabled: Full encryption | Medium |
| MP.JL.ASDW11INT.148 | DriveEncryption.8 | Allow devices compliant with InstantGo or HSTI to opt out of pre-boot PIN is set to Disabled | Medium |
| MP.JL.ASDW11INT.149 | DriveEncryption.9 | Allow enhanced PINs for startup is set to Enabled | Medium |
| MP.JL.ASDW11INT.150 | DriveEncryption.10 | Allow network unlock at startup is set to Enabled | Medium |
| MP.JL.ASDW11INT.151 | DriveEncryption.11 | Allow Secure Boot for integrity validation is set to Enabled | Medium |
| MP.JL.ASDW11INT.152 | DriveEncryption.12 | Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent, Configure user storage of BitLocker recovery information, OSRecoveryKeyUsageDropDown_Name, Omit recovery options from the BitLocker setup wizard, Save BitLocker recovery information to AD DS for operating system drives, Do not enable BitLocker until recovery information is stored to AD DS for operating system drives, Configure storage of BitLocker recovery information to AD DS is set to Enabled: True, Allow 48-digit recovery password, Allow 256-bit recovery key, True, True, True, Store recovery passwords and key packages | Medium |
| MP.JL.ASDW11INT.153 | DriveEncryption.13 | Configure minimum PIN length for startup: Minimum characters is set to Enabled: 15 | Medium |
| MP.JL.ASDW11INT.154 | DriveEncryption.14 | Configure use of passwords for operating system drives is set to Enabled: require complexity, minimum length 15 | Medium |
| MP.JL.ASDW11INT.155 | DriveEncryption.15 | Disallow standard users from changing the PIN or password is set to Disabled | Medium |
| MP.JL.ASDW11INT.156 | DriveEncryption.16 | Enforce drive encryption type on operating system drives: Select the encryption type is set to Enabled: Full encryption | Medium |
| MP.JL.ASDW11INT.157 | DriveEncryption.17 | Require additional authentication at startup: Configure TPM startup key, Configure TPM startup PIN, Configure TPM startup key and PIN, Configure TPM startup is set to Enabled: Allow startup key with TPM, Allow startup PIN with TPM, Allow startup key and PIN with TPM, Do not allow TPM | Medium |
| MP.JL.ASDW11INT.158 | DriveEncryption.18 | Reset platform validation data after BitLocker recovery is set to Enabled | Medium |
| MP.JL.ASDW11INT.159 | DriveEncryption.19 | Choose how BitLocker-protected removable drives can be recovered is set to Enabled | Medium |
| MP.JL.ASDW11INT.160 | DriveEncryption.20 | Configure use of passwords for removable data drives is set to Enabled: require password, require complexity, minimum length 15 | Medium |
| MP.JL.ASDW11INT.161 | DriveEncryption.21 | Control use of BitLocker on removable drives: Allow users to apply BitLocker protection on removable data drives is set to Enabled: True | Medium |
| MP.JL.ASDW11INT.162 | DriveEncryption.22 | Deny write access to removable drives not protected by BitLocker is set to Enabled | Medium |
| MP.JL.ASDW11INT.163 | DriveEncryption.23 | Enforce drive encryption type on removable data drives: Select the encryption type is set to Enabled: Full encryption | Medium |
| MP.JL.ASDW11INT.164 | DriveEncryption.24 | Interactive Logon Machine Account Lockout Threshold is set to 10 | Medium |
| MP.JL.ASDW11INT.165 | EndpointDeviceControl.1 | All Removable Storage classes: Deny all access is set to Enabled | Medium |
| MP.JL.ASDW11INT.166 | EndpointDeviceControl.2 | CD and DVD: Deny execute access is set to Enabled | Medium |
| MP.JL.ASDW11INT.167 | EndpointDeviceControl.3 | CD and DVD: Deny read access is set to Disabled | Medium |
| MP.JL.ASDW11INT.168 | EndpointDeviceControl.4 | CD and DVD: Deny write access is set to Enabled | Medium |
| MP.JL.ASDW11INT.169 | EndpointDeviceControl.5 | Removable Disks: Deny execute access is set to Enabled | Medium |
| MP.JL.ASDW11INT.170 | EndpointDeviceControl.6 | Removable Disks: Deny read access is set to Disabled | Medium |
| MP.JL.ASDW11INT.171 | EndpointDeviceControl.7 | Removable Disk Deny Write Access is set to Enabled | Medium |
| MP.JL.ASDW11INT.172 | EndpointDeviceControl.8 | Tape Drives: Deny execute access is set to Enabled | Medium |
| MP.JL.ASDW11INT.173 | EndpointDeviceControl.9 | Tape Drives: Deny read access is set to Disabled | Medium |
| MP.JL.ASDW11INT.174 | EndpointDeviceControl.10 | Tape Drives: Deny write access is set to Enabled | Medium |
| MP.JL.ASDW11INT.175 | EndpointDeviceControl.11 | WPD Devices: Deny read access is set to Disabled | Medium |
| MP.JL.ASDW11INT.176 | EndpointDeviceControl.12 | WPD Devices: Deny write access is set to Enabled | Medium |
| MP.JL.ASDW11INT.177 | FileAndPrintSharing.1 | Prevent users from sharing files within their profile. (User) is set to Enabled | Medium |
| MP.JL.ASDW11INT.178 | GroupPolicyProcessing.1 | Hardened UNC Paths: Name, Value is set to Enabled: RequireMutualAuthentication=1,RequireIntegrity=1, \\*\NETLOGON, \\*\SYSVOL | Medium |
| MP.JL.ASDW11INT.179 | GroupPolicyProcessing.2 | Configure registry policy processing: Do not apply during periodic background processing, Process even if the Group Policy objects have not changed is set to Enabled: False, True | Medium |
| MP.JL.ASDW11INT.180 | GroupPolicyProcessing.3 | Configure security policy processing: Do not apply during periodic background processing, Process even if the Group Policy objects have not changed is set to Enabled: False, True | Medium |
| MP.JL.ASDW11INT.181 | InstallingApplications.1 | Configure Windows Defender SmartScreen: Pick one of the following settings is set to Enabled: Warn and prevent bypass | Medium |
| MP.JL.ASDW11INT.182 | InstallingApplications.2 | Prevent Override For Files In Shell is set to Enabled | Medium |
| MP.JL.ASDW11INT.183 | InstallingApplications.3 | MSI Allow User Control Over Install is set to Disabled | Medium |
| MP.JL.ASDW11INT.184 | InstallingApplications.4 | MSI Always Install With Elevated Privileges is set to Disabled | Medium |
| MP.JL.ASDW11INT.185 | InstallingApplications.5 | MSI Always Install With Elevated Privileges (User) is set to Disabled | Medium |
| MP.JL.ASDW11INT.186 | LegacyAndRunOnceLists.1 | Do not process the legacy run list is set to Enabled | Medium |
| MP.JL.ASDW11INT.187 | LegacyAndRunOnceLists.2 | Do not process the run once list is set to Enabled | Medium |
| MP.JL.ASDW11INT.188 | LegacyAndRunOnceLists.3 | Run these programs at user logon is set to Disabled | Medium |
| MP.JL.ASDW11INT.189 | MicrosoftAccounts.1 | Allow Microsoft accounts to be optional is set to Enabled | Medium |
| MP.JL.ASDW11INT.190 | MicrosoftAccounts.2 | Block all consumer Microsoft account user authentication is set to Enabled | Medium |
| MP.JL.ASDW11INT.191 | MicrosoftAccounts.3 | Disable One Drive File Sync is set to Sync disabled. | Medium |
| MP.JL.ASDW11INT.192 | MssSettings.1 | MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing): DisableIPSourceRoutingIPv6 is set to Enabled: Highest protection, source routing is completely disabled | Medium |
| MP.JL.ASDW11INT.193 | MssSettings.2 | MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing): DisableIPSourceRouting is set to Enabled: Highest protection, source routing is completely disabled | Medium |
| MP.JL.ASDW11INT.194 | MssSettings.3 | MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes is set to Disabled | Medium |
| MP.JL.ASDW11INT.195 | NetbiosOverTcpip.1 | NetBIOS over TCP/IP is set to Disabled on every network interface | Medium |
| MP.JL.ASDW11INT.196 | NetworkAuthentication.1 | Network security: Configure encryption types allowed for Kerberos is set to AES128_HMAC_SHA1, AES256_HMAC_SHA1 | Medium |
| MP.JL.ASDW11INT.197 | NetworkAuthentication.2 | Network Security LAN Manager Authentication Level is set to Send LM and NTLMv2 responses only. Refuse LM and NTLM | Medium |
| MP.JL.ASDW11INT.198 | NetworkAuthentication.3 | Network Security Minimum Session Security For NTLMSSP Based Clients is set to Require NTLM and 128-bit encryption | Medium |
| MP.JL.ASDW11INT.199 | NetworkAuthentication.4 | Network Security Minimum Session Security For NTLMSSP Based Servers is set to Require NTLM and 128-bit encryption | Medium |
| MP.JL.ASDW11INT.200 | NoLmHashPolicy.1 | Network Security Do Not Store LAN Manager Hash Value On Next Password Change is set to Enable | Medium |
| MP.JL.ASDW11INT.201 | PasswordAndLogonAuthenticationPolicy.1 | Turn off picture password sign-in is set to Enabled | Medium |
| MP.JL.ASDW11INT.202 | PasswordAndLogonAuthenticationPolicy.2 | Turn on convenience PIN sign-in is set to Disabled | Medium |
| MP.JL.ASDW11INT.203 | PasswordAndLogonAuthenticationPolicy.3 | Maximum Password Age is set to 0 | Medium |
| MP.JL.ASDW11INT.204 | PasswordAndLogonAuthenticationPolicy.4 | Minimum Password Length is at least 15 | Medium |
| MP.JL.ASDW11INT.205 | PasswordAndLogonAuthenticationPolicy.5 | Relax Minimum Password Length Limits is set to Enabled | Medium |
| MP.JL.ASDW11INT.206 | PasswordAndLogonAuthenticationPolicy.6 | Password Complexity is set to 0 | Medium |
| MP.JL.ASDW11INT.207 | PasswordAndLogonAuthenticationPolicy.7 | Clear Text Password is set to 0 | Medium |
| MP.JL.ASDW11INT.208 | PasswordAndLogonAuthenticationPolicy.8 | Accounts Limit Local Account Use Of Blank Passwords To Console Logon Only is set to Enabled | Medium |
| MP.JL.ASDW11INT.209 | PowerManagement.1 | Allow standby states (S1-S3) when sleeping (on battery) is set to Disabled | Medium |
| MP.JL.ASDW11INT.210 | PowerManagement.2 | Allow standby states (S1-S3) when sleeping (plugged in) is set to Disabled | Medium |
| MP.JL.ASDW11INT.211 | PowerManagement.3 | Require a password when a computer wakes (on battery) is set to Enabled | Medium |
| MP.JL.ASDW11INT.212 | PowerManagement.4 | Require a password when a computer wakes (plugged in) is set to Enabled | Medium |
| MP.JL.ASDW11INT.213 | PowerManagement.5 | Specify the system hibernate timeout (on battery): System Hibernate Timeout (seconds) is set to Enabled: 0 | Medium |
| MP.JL.ASDW11INT.214 | PowerManagement.6 | Specify the system hibernate timeout (plugged in): System Hibernate Timeout (seconds) is set to Enabled: 0 | Medium |
| MP.JL.ASDW11INT.215 | PowerManagement.7 | Specify the system sleep timeout (on battery): System Sleep Timeout (seconds) is set to Enabled: 0 | Medium |
| MP.JL.ASDW11INT.216 | PowerManagement.8 | Specify the system sleep timeout (plugged in): System Sleep Timeout (seconds) is set to Enabled: 0 | Medium |
| MP.JL.ASDW11INT.217 | PowerManagement.9 | Unattended Sleep Timeout On Battery is set to 0 | Medium |
| MP.JL.ASDW11INT.218 | PowerManagement.10 | Unattended Sleep Timeout Plugged In is set to 0 | Medium |
| MP.JL.ASDW11INT.219 | PowerManagement.11 | Turn Off Hybrid Sleep On Battery is set to Enabled (hybrid sleep turned off) | Medium |
| MP.JL.ASDW11INT.220 | PowerManagement.12 | Turn Off Hybrid Sleep Plugged In is set to Enabled (hybrid sleep turned off) | Medium |
| MP.JL.ASDW11INT.221 | PowerManagement.13 | Show hibernate in the power options menu is set to Disabled | Medium |
| MP.JL.ASDW11INT.222 | PowerManagement.14 | Show sleep in the power options menu is set to Disabled | Medium |
| MP.JL.ASDW11INT.223 | PowerShell.1 | Turn on Module Logging: Module Names is set to Enabled: * | Medium |
| MP.JL.ASDW11INT.224 | PowerShell.2 | Turn on PowerShell Script Block Logging is set to Enabled | Medium |
| MP.JL.ASDW11INT.225 | PowerShell.3 | Turn on PowerShell Transcription is set to Enabled: Transcript output directory <organisation defined> | Medium |
| MP.JL.ASDW11INT.226 | PowerShell.4 | Turn on Script Execution: Execution Policy is set to Enabled: Allow only signed scripts | Medium |
| MP.JL.ASDW11INT.227 | Printers.1 | Configure RPC packet level privacy setting for incoming connections is set to Enabled | Medium |
| MP.JL.ASDW11INT.228 | Printers.2 | Configure Redirection Guard: Redirection Guard Options is set to Enabled: Redirection Guard Enabled | Medium |
| MP.JL.ASDW11INT.229 | Printers.3 | Configure RPC connection settings: Protocol to use for outgoing RPC connections, Use authentication for outgoing RPC connections is set to Enabled: RPC over TCP, Default | Medium |
| MP.JL.ASDW11INT.230 | Printers.4 | Configure RPC listener settings: Protocols to allow for incoming RPC connections, Authentication protocol to use for incoming RPC connections is set to Enabled: RPC over TCP, Negotiate | Medium |
| MP.JL.ASDW11INT.231 | Printers.5 | Configure RPC over TCP port: RPC over TCP port is set to Enabled: 0 | Medium |
| MP.JL.ASDW11INT.232 | Printers.6 | Limits print driver installation to Administrators is set to Enabled | Medium |
| MP.JL.ASDW11INT.233 | Printers.7 | Manage Print Driver signature validation: Select the driver signature mechanism for this computer is set to Enabled: Allow all validly signed drivers | Medium |
| MP.JL.ASDW11INT.234 | Printers.8 | Manage processing of Queue-specific files: Manage processing of Queue-Specific files is set to Enabled: Limit Queue-specific files to Color profiles | Medium |
| MP.JL.ASDW11INT.235 | Printers.9 | Turn off downloading of print drivers over HTTP is set to Enabled | Medium |
| MP.JL.ASDW11INT.236 | RegistryEditingTools.1 | Prevent access to registry editing tools (User): Disable regedit from running silently? (User) is set to Enabled: Yes | Medium |
| MP.JL.ASDW11INT.237 | RemoteAssistance.1 | Configure Offer Remote Assistance is set to Disabled | Medium |
| MP.JL.ASDW11INT.238 | RemoteAssistance.2 | Configure Solicited Remote Assistance is set to Disabled | Medium |
| MP.JL.ASDW11INT.239 | RemoteDesktopServices.1 | Encryption Oracle Remediation: Protection Level is set to Enabled: Force Updated Clients | Medium |
| MP.JL.ASDW11INT.240 | RemoteDesktopServices.2 | Remote host allows delegation of non-exportable credentials is set to Enabled | Medium |
| MP.JL.ASDW11INT.241 | RemoteDesktopServices.3 | Configure server authentication for client: Authentication setting is set to Enabled: Do not connect if authentication fails | Medium |
| MP.JL.ASDW11INT.242 | RemoteDesktopServices.4 | Do not allow passwords to be saved is set to Enabled | Medium |
| MP.JL.ASDW11INT.243 | RemoteDesktopServices.5 | Allow users to connect remotely by using Remote Desktop Services is set to Enabled | Medium |
| MP.JL.ASDW11INT.244 | RemoteDesktopServices.6 | Do not allow Clipboard redirection is set to Enabled | Medium |
| MP.JL.ASDW11INT.245 | RemoteDesktopServices.7 | Do not allow drive redirection is set to Enabled | Medium |
| MP.JL.ASDW11INT.246 | RemoteDesktopServices.8 | Always prompt for password upon connection is set to Enabled | Medium |
| MP.JL.ASDW11INT.247 | RemoteDesktopServices.9 | Require secure RPC communication is set to Enabled | Medium |
| MP.JL.ASDW11INT.248 | RemoteDesktopServices.10 | Require use of specific security layer for remote (RDP) connections: Security Layer is set to Enabled: SSL | Medium |
| MP.JL.ASDW11INT.249 | RemoteDesktopServices.11 | Require user authentication for remote connections by using Network Level Authentication is set to Enabled | Medium |
| MP.JL.ASDW11INT.250 | RemoteDesktopServices.12 | Set client connection encryption level: Encryption Level is set to Enabled: High Level | Medium |
| MP.JL.ASDW11INT.251 | RemoteDesktopServices.13 | Allow log on through Remote Desktop Services is set to Remote Desktop Users | Medium |
| MP.JL.ASDW11INT.252 | RemoteDesktopServices.14 | Deny Remote Desktop Services Log On includes BUILTIN\Administrators, NT AUTHORITY\Local account | Medium |
| MP.JL.ASDW11INT.253 | RemoteProcedureCall.1 | Restrict Unauthenticated RPC clients: RPC Runtime Unauthenticated Client Restriction to Apply is set to Enabled: Authenticated | Medium |
| MP.JL.ASDW11INT.254 | ReportingSystemInformation.1 | Turn off Inventory Collector is set to Enabled | Medium |
| MP.JL.ASDW11INT.255 | ReportingSystemInformation.2 | Allow Telemetry is set to Security | Medium |
| MP.JL.ASDW11INT.256 | ReportingSystemInformation.3 | Configure Corporate Windows Error Reporting is set to Enabled: server and port <organisation defined>, Connect using SSL | Medium |
| MP.JL.ASDW11INT.257 | SafeMode.1 | SafeModeBlockNonAdmins is set to REG_DWORD 1 | Medium |
| MP.JL.ASDW11INT.258 | SecureChannelCommunications.1 | Domain Member Digitally Encrypt Or Sign Secure Channel Data Always is set to 1 | Medium |
| MP.JL.ASDW11INT.259 | SecureChannelCommunications.2 | Domain Member Digitally Encrypt Secure Channel Data When Possible is set to 1 | Medium |
| MP.JL.ASDW11INT.260 | SecureChannelCommunications.3 | Domain Member Digitally Sign Secure Channel Data When Possible is set to 1 | Medium |
| MP.JL.ASDW11INT.261 | SecureChannelCommunications.4 | Domain Member Require Strong Session Key is set to 1 | Medium |
| MP.JL.ASDW11INT.262 | SecurityPolicies.1 | Turn off multicast name resolution is set to Enabled | Medium |
| MP.JL.ASDW11INT.263 | SecurityPolicies.2 | Allow Auto Connect To Wi Fi Sense Hotspots is set to Block | Medium |
| MP.JL.ASDW11INT.264 | SecurityPolicies.3 | Allow Windows Consumer Features is set to Block | Medium |
| MP.JL.ASDW11INT.265 | SecurityPolicies.4 | Turn off heap termination on corruption is set to Disabled | Medium |
| MP.JL.ASDW11INT.266 | SecurityPolicies.5 | Turn off shell protocol protected mode is set to Disabled | Medium |
| MP.JL.ASDW11INT.267 | SecurityPolicies.6 | Prevent downloading of enclosures is set to Enabled | Medium |
| MP.JL.ASDW11INT.268 | SecurityPolicies.7 | Allow Indexing Encrypted Stores Or Items is set to Block | Medium |
| MP.JL.ASDW11INT.269 | SecurityPolicies.8 | Allow Game DVR is set to Block | Medium |
| MP.JL.ASDW11INT.270 | SecurityPolicies.9 | Domain Member Disable Machine Account Password Changes is set to 0 | Medium |
| MP.JL.ASDW11INT.271 | SecurityPolicies.10 | Domain Member Maximum Machine Account Password Age is set to 30 | Medium |
| MP.JL.ASDW11INT.272 | SecurityPolicies.11 | Network Security Allow PKU2U Authentication Requests is set to Block (on-premises AD) or Allow (hybrid and Microsoft Entra ID) | Medium |
| MP.JL.ASDW11INT.273 | SecurityPolicies.12 | Network Security LDAP Client Signing Requirements is set to 1 | Medium |
| MP.JL.ASDW11INT.274 | SecurityPolicies.13 | System Objects Strengthen Default Permissions Of Internal System Objects is set to 1 | Medium |
| MP.JL.ASDW11INT.275 | ServerMessageBlockSessions.1 | Configure SMB v1 client driver: Configure MrxSmb10 driver is set to Enabled: Disable driver (recommended) | Medium |
| MP.JL.ASDW11INT.276 | ServerMessageBlockSessions.2 | Configure SMB v1 server is set to Disabled | Medium |
| MP.JL.ASDW11INT.277 | ServerMessageBlockSessions.3 | Microsoft Network Client Digitally Sign Communications Always is set to Enable | Medium |
| MP.JL.ASDW11INT.278 | ServerMessageBlockSessions.4 | Microsoft Network Client Send Unencrypted Password To Third Party SMB Servers is set to Disable | Medium |
| MP.JL.ASDW11INT.279 | ServerMessageBlockSessions.5 | Microsoft Network Server Digitally Sign Communications Always is set to Enable | Medium |
| MP.JL.ASDW11INT.280 | SessionLocking.1 | Prevent enabling lock screen camera is set to Enabled | Medium |
| MP.JL.ASDW11INT.281 | SessionLocking.2 | Prevent enabling lock screen slide show is set to Enabled | Medium |
| MP.JL.ASDW11INT.282 | SessionLocking.3 | Turn off app notifications on the lock screen is set to Enabled | Medium |
| MP.JL.ASDW11INT.283 | SessionLocking.4 | Let Apps Activate With Voice Above Lock is set to Force deny. Windows apps cannot be activated by voice while the screen is locked, and users cannot change it. | Medium |
| MP.JL.ASDW11INT.284 | SessionLocking.5 | Allow Windows Ink Workspace is set to ink workspace is enabled (feature is turned on), but the user cannot access it above the lock screen. | Medium |
| MP.JL.ASDW11INT.285 | SessionLocking.6 | Interactive Logon Machine Inactivity Limit is set to 900 seconds or fewer, but not 0 | Medium |
| MP.JL.ASDW11INT.286 | SessionLocking.7 | Enable screen saver (User) is set to Enabled | Medium |
| MP.JL.ASDW11INT.287 | SessionLocking.8 | Password protect the screen saver (User) is set to Enabled | Medium |
| MP.JL.ASDW11INT.288 | SessionLocking.9 | Screen saver timeout (User): Seconds: (User) is set to Enabled: 900 or fewer, but not 0 | Medium |
| MP.JL.ASDW11INT.289 | SessionLocking.10 | Turn off toast notifications on the lock screen (User) is set to Enabled | Medium |
| MP.JL.ASDW11INT.290 | SessionLocking.11 | Allow Third Party Suggestions In Windows Spotlight (User) is set to Block | Medium |
| MP.JL.ASDW11INT.291 | SoundRecorder.1 | Do not allow Sound Recorder to run is set to Enabled | Medium |
| MP.JL.ASDW11INT.292 | SystemBackupAndRestore.1 | Backup Files And Directories is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.293 | SystemBackupAndRestore.2 | Restore Files And Directories is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.294 | SystemCryptography.1 | System Cryptography Force Strong Key Protection is set to 2 | Medium |
| MP.JL.ASDW11INT.295 | SystemCryptography.2 | Allow Fips Algorithm Policy is set to Allow | Medium |
| MP.JL.ASDW11INT.296 | UserRightsPolicies.1 | Access Credential Manager As Trusted Caller is set to No one (blank) | Medium |
| MP.JL.ASDW11INT.297 | UserRightsPolicies.2 | Access From Network is set to BUILTIN\Remote Desktop Users | Medium |
| MP.JL.ASDW11INT.298 | UserRightsPolicies.3 | Act As Part Of The Operating System is set to No one (blank) | Medium |
| MP.JL.ASDW11INT.299 | UserRightsPolicies.4 | Allow Local Log On is set to BUILTIN\Users | Medium |
| MP.JL.ASDW11INT.300 | UserRightsPolicies.5 | Create Page File is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.301 | UserRightsPolicies.6 | Create Token is set to No one (blank) | Medium |
| MP.JL.ASDW11INT.302 | UserRightsPolicies.7 | Create Global Objects is set to NT AUTHORITY\SERVICE, NT AUTHORITY\NETWORK SERVICE, NT AUTHORITY\LOCAL SERVICE, BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.303 | UserRightsPolicies.8 | Create Permanent Shared Objects is set to No one (blank) | Medium |
| MP.JL.ASDW11INT.304 | UserRightsPolicies.9 | Debug Programs is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.305 | UserRightsPolicies.10 | Deny Access From Network includes BUILTIN\Administrators, NT AUTHORITY\Local account | Medium |
| MP.JL.ASDW11INT.306 | UserRightsPolicies.11 | Deny Log On As Batch Job includes BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.307 | UserRightsPolicies.12 | Deny Local Log On includes BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.308 | UserRightsPolicies.13 | Deny Log On As Service includes BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.309 | UserRightsPolicies.14 | Enable Delegation is set to No one (blank) | Medium |
| MP.JL.ASDW11INT.310 | UserRightsPolicies.15 | Remote Shutdown is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.311 | UserRightsPolicies.16 | Impersonate Client is set to NT AUTHORITY\SERVICE, NT AUTHORITY\NETWORK SERVICE, NT AUTHORITY\LOCAL SERVICE, BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.312 | UserRightsPolicies.17 | Load Unload Device Drivers is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.313 | UserRightsPolicies.18 | Lock Memory is set to No one (blank) | Medium |
| MP.JL.ASDW11INT.314 | UserRightsPolicies.19 | Modify Firmware Environment is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.315 | UserRightsPolicies.20 | Manage Volume is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.316 | UserRightsPolicies.21 | Profile Single Process is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.317 | UserRightsPolicies.22 | Take Ownership is set to BUILTIN\Administrators | Medium |
| MP.JL.ASDW11INT.318 | WebProxyAutoDiscoveryProtocol.1 | hosts file entry 255.255.255.255 wpad is set to Present | Medium |
| MP.JL.ASDW11INT.319 | WindowsCopilot.1 | Turn Off Copilot in Windows (User) is set to Disable Copilot | Medium |
| MP.JL.ASDW11INT.320 | WindowsRemoteManagement.1 | Allow Basic authentication is set to Disabled | Medium |
| MP.JL.ASDW11INT.321 | WindowsRemoteManagement.2 | Allow unencrypted traffic is set to Disabled | Medium |
| MP.JL.ASDW11INT.322 | WindowsRemoteManagement.3 | Disallow Digest authentication is set to Enabled | Medium |
| MP.JL.ASDW11INT.323 | WindowsRemoteManagement.4 | Allow Basic authentication is set to Disabled | Medium |
| MP.JL.ASDW11INT.324 | WindowsRemoteManagement.5 | Allow unencrypted traffic is set to Disabled | Medium |
| MP.JL.ASDW11INT.325 | WindowsRemoteManagement.6 | Disallow WinRM from storing RunAs credentials is set to Enabled | Medium |
| MP.JL.ASDW11INT.326 | WindowsRemoteShellAccess.1 | Allow Remote Shell Access is set to Disabled | Medium |
| MP.JL.ASDW11INT.327 | WindowsSearch.1 | Do Not Use Web Results is set to Not allowed. Queries won't be performed on the web and web results won't be displayed when a user performs a query in Search. | Medium |
| MP.JL.ASDW11INT.328 | DisplayingFileExtensions.1 | HideFileExt is set to REG_DWORD 0 | Low |
| MP.JL.ASDW11INT.329 | FileAndFolderSecurityProperties.1 | Remove Security tab (User) is set to Enabled | Low |
| MP.JL.ASDW11INT.330 | LocationAwareness.1 | Allow Location is set to Force Location Off. All Location Privacy settings are toggled off and grayed out. Users cannot change the settings, and no apps are allowed access to the Location service, including Cortana and Search. | Low |
| MP.JL.ASDW11INT.331 | LocationAwareness.2 | Turn off location scripting is set to Enabled | Low |
| MP.JL.ASDW11INT.332 | LocationAwareness.3 | Turn off Windows Location Provider is set to Enabled | Low |
| MP.JL.ASDW11INT.333 | MicrosoftStore.1 | Turn off access to the Store is set to Enabled | Low |
| MP.JL.ASDW11INT.334 | MicrosoftStore.2 | Turn off the Store application is set to Enabled | Low |
| MP.JL.ASDW11INT.335 | ResultantSetOfPolicyReporting.1 | Determine if interactive users can generate Resultant Set of Policy data (User) is set to Enabled | Low |
| MP.JL.ASDW11INT.336 | AnonymousConnections.7 | Network Access Restrict Clients Allowed To Make Remote Calls To SAM is set to O:BAG:BAD:(A;;RC;;;BA) | Medium |
