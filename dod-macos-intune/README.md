# DoD Apple macOS 27 STIG

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the DoD Apple macOS 27 STIG v1.1. One test per setting; tests are numbered in the order they were added (MP.JL.DODMACINT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/dod-macos-intune
    Connect-Maester
    Invoke-Maester -Pack JL.DODMACINT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

The settings are delivered as custom configuration profiles (`.mobileconfig`), so the tests open each macOS custom
profile and read the keys inside it. A test passes when every setting it checks is set as required by at least one
**assigned** profile and no other assigned profile sets it otherwise. What a test checks is in its parameters
(`Get-MtTest -Path ./dod-macos-intune | Select-Object -ExpandProperty Parameters` lists them):

| Parameter | Default | Effect |
| --- | --- | --- |
| `PayloadType` | per test | The payload type or preference domain of each setting. |
| `Key` | per test | The key of each setting, same position; `/` goes into a dictionary or list. |
| `Operator` | per test | How each value is compared, same position. |
| `Expected` | per test | The required value of each setting, same position; `\|` separates a list's values. |
| `PolicyNameFilter` | none | Only profiles whose name matches this wildcard count. |
| `IncludeUnassigned` | `false` | Count profiles that are not assigned to anything. |
| `AllowConflicts` | `false` | Pass even when a counted profile sets a conflicting value. |

Rules that need a script or a manual check are listed as skipped, with the reason.

Set a filter for every test at once with `GlobalSettings`, or tune one test with `TestSettings`, in
`maester-config.json`:

```json
{
  "GlobalSettings": { "JLIntune.PolicyNameFilter": "STIG-macOS-*" }
}
```

## Known limitations

- A Settings Catalog or device restriction policy that sets a conflicting value is not noticed.
- Signed or binary `.mobileconfig` files are not read; the test names them.
- Custom preference-file profiles are not read.

## Moving to a new benchmark version

The benchmark's name and version are set in one place: `tests/frameworks/dod-macos27-stig.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## dod-macos-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.DODMACINT.001 | APPL-27-000001 | Unlock with Apple Watch is set to Disabled | Medium |
| MP.JL.DODMACINT.002 | APPL-27-000002 | Password to unlock the screen saver is set to Required | Medium |
| MP.JL.DODMACINT.003 | APPL-27-000003 | Screen saver password delay is at most 5 seconds | Medium |
| MP.JL.DODMACINT.004 | APPL-27-000005 | Action when a smart token is removed is set to Lock the session | Medium |
| MP.JL.DODMACINT.005 | APPL-27-000007 | Hot corners is set to Disabled | Medium |
| MP.JL.DODMACINT.006 | APPL-27-000009 | Host information at the login window is set to Hidden | Medium |
| MP.JL.DODMACINT.007 | APPL-27-000012 | Temporary and emergency account removal is set to within 72 hours | Medium |
| MP.JL.DODMACINT.008 | APPL-27-000014 | Automatic time setting is set to Enforced | Medium |
| MP.JL.DODMACINT.009 | APPL-27-000022 | Failed login attempts allowed is set to 3 or fewer | Medium |
| MP.JL.DODMACINT.010 | APPL-27-000023 | Notice and consent banner text for remote login is set to the DoW banner | Medium |
| MP.JL.DODMACINT.011 | APPL-27-000024 | SSH banner is set to shown before login | Medium |
| MP.JL.DODMACINT.012 | APPL-27-000025 | Notice and consent banner at the login window is set to the DoW banner | Medium |
| MP.JL.DODMACINT.013 | APPL-27-000030 | Access control lists on audit log files is set to None | Medium |
| MP.JL.DODMACINT.014 | APPL-27-000031 | Access control lists on the audit log folder is set to None | Medium |
| MP.JL.DODMACINT.015 | APPL-27-000033 | FileVault automatic login is set to Disabled | Medium |
| MP.JL.DODMACINT.016 | APPL-27-000051 | SSH server client alive interval is set to 900 | Medium |
| MP.JL.DODMACINT.017 | APPL-27-000052 | SSH server client alive count is set to 1 | Medium |
| MP.JL.DODMACINT.018 | APPL-27-000053 | SSH server login grace time is set to 30 | Medium |
| MP.JL.DODMACINT.019 | APPL-27-000054 | SSH server ciphers is set to FIPS-compliant only | High |
| MP.JL.DODMACINT.020 | APPL-27-000057 | SSH client ciphers is set to FIPS-compliant only | High |
| MP.JL.DODMACINT.021 | APPL-27-000060 | Account lockout time is at least 15 minutes | Medium |
| MP.JL.DODMACINT.022 | APPL-27-000070 | Screen saver idle time is set to 900 seconds or less | Medium |
| MP.JL.DODMACINT.023 | APPL-27-000090 | Unlocking another user's session is set to Disabled | Medium |
| MP.JL.DODMACINT.024 | APPL-27-000100 | Root login is set to Disabled | Medium |
| MP.JL.DODMACINT.025 | APPL-27-000110 | SSH client server alive interval is set to 900 | Medium |
| MP.JL.DODMACINT.026 | APPL-27-000120 | SSH server inactive channel timeout is set to 900 | Medium |
| MP.JL.DODMACINT.027 | APPL-27-000130 | SSH server unused connection timeout is set to 900 | Medium |
| MP.JL.DODMACINT.028 | APPL-27-000140 | SSH client server alive count is set to 0 | Medium |
| MP.JL.DODMACINT.029 | APPL-27-000160 | Automatic logout delay is set to 86400 seconds | Medium |
| MP.JL.DODMACINT.030 | APPL-27-000170 | Time server is set to a USNO time server | Medium |
| MP.JL.DODMACINT.031 | APPL-27-000180 | Time synchronization service is set to Running | Medium |
| MP.JL.DODMACINT.032 | APPL-27-000190 | sudo logging is set to Enabled | Medium |
| MP.JL.DODMACINT.033 | APPL-27-001001 | Auditing of administrative actions is set to Enabled | Medium |
| MP.JL.DODMACINT.034 | APPL-27-001002 | Auditing of logins and logouts is set to Enabled | Medium |
| MP.JL.DODMACINT.035 | APPL-27-001003 | Security auditing service is set to Running | Medium |
| MP.JL.DODMACINT.036 | APPL-27-001012 | Audit log file owner is set to root | Medium |
| MP.JL.DODMACINT.037 | APPL-27-001013 | Audit log folder owner is set to root | Medium |
| MP.JL.DODMACINT.038 | APPL-27-001014 | Audit log file group is set to wheel | Medium |
| MP.JL.DODMACINT.039 | APPL-27-001015 | Audit log folder group is set to wheel | Medium |
| MP.JL.DODMACINT.040 | APPL-27-001016 | Audit log file mode is set to 440 or stricter | Medium |
| MP.JL.DODMACINT.041 | APPL-27-001017 | Audit log folder mode is set to 700 or stricter | Medium |
| MP.JL.DODMACINT.042 | APPL-27-001020 | Auditing of attribute deletions is set to Enabled | Medium |
| MP.JL.DODMACINT.043 | APPL-27-001021 | Auditing of attribute changes is set to Enabled | Medium |
| MP.JL.DODMACINT.044 | APPL-27-001022 | Auditing of failed reads is set to Enabled | Medium |
| MP.JL.DODMACINT.045 | APPL-27-001023 | Auditing of failed writes is set to Enabled | Medium |
| MP.JL.DODMACINT.046 | APPL-27-001024 | Auditing of failed program execution is set to Enabled | Medium |
| MP.JL.DODMACINT.047 | APPL-27-001029 | Audit record retention is set to 7 days | Low |
| MP.JL.DODMACINT.048 | APPL-27-001030 | Audit storage free space warning is set to 25 percent | Medium |
| MP.JL.DODMACINT.049 | APPL-27-001031 | Audit failure notification is set to Enabled | Medium |
| MP.JL.DODMACINT.050 | APPL-27-001044 | Auditing of authentication events is set to Enabled | Medium |
| MP.JL.DODMACINT.051 | APPL-27-001060 | Smart card certificate trust check is set to Moderate | Medium |
| MP.JL.DODMACINT.052 | APPL-27-001100 | Root login over SSH is set to Disabled | Medium |
| MP.JL.DODMACINT.053 | APPL-27-001110 | audit_control file group is set to wheel | Medium |
| MP.JL.DODMACINT.054 | APPL-27-001120 | audit_control file owner is set to root | Medium |
| MP.JL.DODMACINT.055 | APPL-27-001130 | audit_control file mode is set to 440 or stricter | Medium |
| MP.JL.DODMACINT.056 | APPL-27-001140 | Access control lists on audit_control is set to None | Medium |
| MP.JL.DODMACINT.057 | APPL-27-001150 | SSH password authentication is set to Disabled | High |
| MP.JL.DODMACINT.058 | APPL-27-002001 | SMB file sharing is set to Disabled | Medium |
| MP.JL.DODMACINT.059 | APPL-27-002003 | NFS service is set to Disabled | Medium |
| MP.JL.DODMACINT.060 | APPL-27-002004 | Location Services is set to Disabled | Medium |
| MP.JL.DODMACINT.061 | APPL-27-002005 | Bonjour multicast advertising is set to Disabled | Medium |
| MP.JL.DODMACINT.062 | APPL-27-002006 | UUCP service is set to Disabled | Medium |
| MP.JL.DODMACINT.063 | APPL-27-002007 | Internet Sharing is set to Disabled | Medium |
| MP.JL.DODMACINT.064 | APPL-27-002008 | Built-in web server is set to Disabled | Medium |
| MP.JL.DODMACINT.065 | APPL-27-002009 | AirDrop is set to Disabled | Medium |
| MP.JL.DODMACINT.066 | APPL-27-002010 | FaceTime includes Blocked | Medium |
| MP.JL.DODMACINT.067 | APPL-27-002012 | iCloud Calendar is set to Disabled | Medium |
| MP.JL.DODMACINT.068 | APPL-27-002013 | iCloud Reminders is set to Disabled | Medium |
| MP.JL.DODMACINT.069 | APPL-27-002014 | iCloud Contacts is set to Disabled | Medium |
| MP.JL.DODMACINT.070 | APPL-27-002015 | iCloud Mail is set to Disabled | Medium |
| MP.JL.DODMACINT.071 | APPL-27-002016 | iCloud Notes is set to Disabled | Medium |
| MP.JL.DODMACINT.072 | APPL-27-002017 | Camera is set to Disabled | Medium |
| MP.JL.DODMACINT.073 | APPL-27-002020 | Siri is set to Disabled | Medium |
| MP.JL.DODMACINT.074 | APPL-27-002021 | Diagnostic and usage data sent to Apple is set to Disabled | Medium |
| MP.JL.DODMACINT.075 | APPL-27-002022 | Remote Apple Events is set to Disabled | Medium |
| MP.JL.DODMACINT.076 | APPL-27-002023 | Audio recordings sent to Apple is set to Disabled | Medium |
| MP.JL.DODMACINT.077 | APPL-27-002024 | Spotlight search data sent to Apple is set to Disabled | Medium |
| MP.JL.DODMACINT.078 | APPL-27-002035 | Setup Assistant: Apple ID includes Skipped | Medium |
| MP.JL.DODMACINT.079 | APPL-27-002036 | Setup Assistant: Privacy includes Skipped | Medium |
| MP.JL.DODMACINT.080 | APPL-27-002037 | Setup Assistant: iCloud storage includes Skipped | Medium |
| MP.JL.DODMACINT.081 | APPL-27-002038 | TFTP service is set to Disabled | High |
| MP.JL.DODMACINT.082 | APPL-27-002039 | Setup Assistant: Siri includes Skipped | Medium |
| MP.JL.DODMACINT.083 | APPL-27-002040 | iCloud Keychain sync is set to Disabled | Medium |
| MP.JL.DODMACINT.084 | APPL-27-002041 | iCloud document sync is set to Disabled | Medium |
| MP.JL.DODMACINT.085 | APPL-27-002042 | iCloud bookmarks is set to Disabled | Medium |
| MP.JL.DODMACINT.086 | APPL-27-002043 | iCloud Photo Library is set to Disabled | Medium |
| MP.JL.DODMACINT.087 | APPL-27-002050 | Screen Sharing and Remote Desktop is set to Disabled | Medium |
| MP.JL.DODMACINT.088 | APPL-27-002052 | System Settings pane: Wallet and Apple Pay includes Disabled | Medium |
| MP.JL.DODMACINT.089 | APPL-27-002053 | System Settings pane: Siri includes Disabled | Medium |
| MP.JL.DODMACINT.090 | APPL-27-002060 | Gatekeeper: unidentified developers is set to Blocked | High |
| MP.JL.DODMACINT.091 | APPL-27-002062 | Bluetooth is set to Disabled | High |
| MP.JL.DODMACINT.092 | APPL-27-002063 | Guest account is set to Disabled | Medium |
| MP.JL.DODMACINT.093 | APPL-27-002064 | Gatekeeper is set to Enabled | High |
| MP.JL.DODMACINT.094 | APPL-27-002066 | Automatic login is set to Disabled | High |
| MP.JL.DODMACINT.095 | APPL-27-002068 | Home folder permissions is set to 700 or 711 | Medium |
| MP.JL.DODMACINT.096 | APPL-27-002069 | Changing system-wide settings is set to Administrator password required | High |
| MP.JL.DODMACINT.097 | APPL-27-002080 | AirPlay Receiver is set to Disabled | Medium |
| MP.JL.DODMACINT.098 | APPL-27-002090 | Touch ID unlock is set to Disabled | Medium |
| MP.JL.DODMACINT.099 | APPL-27-002100 | Media Sharing is set to Disabled | Medium |
| MP.JL.DODMACINT.100 | APPL-27-002110 | Bluetooth Sharing is set to Disabled | Medium |
| MP.JL.DODMACINT.101 | APPL-27-002120 | Apple ID and internet account changes is set to Disabled | Medium |
| MP.JL.DODMACINT.102 | APPL-27-002140 | Content Caching is set to Disabled | Medium |
| MP.JL.DODMACINT.103 | APPL-27-002150 | iCloud Desktop and Documents sync is set to Disabled | Medium |
| MP.JL.DODMACINT.104 | APPL-27-002160 | Game Center is set to Disabled | Medium |
| MP.JL.DODMACINT.105 | APPL-27-002170 | iCloud Private Relay is set to Disabled | Medium |
| MP.JL.DODMACINT.106 | APPL-27-002180 | Find My is set to Disabled | Medium |
| MP.JL.DODMACINT.107 | APPL-27-002200 | Personalized advertising is set to Disabled | Medium |
| MP.JL.DODMACINT.108 | APPL-27-002210 | Siri and Dictation data sent to Apple is set to Disabled | Medium |
| MP.JL.DODMACINT.109 | APPL-27-002220 | On-device only dictation is set to Enforced | Medium |
| MP.JL.DODMACINT.110 | APPL-27-002240 | Printer Sharing is set to Disabled | Medium |
| MP.JL.DODMACINT.111 | APPL-27-002250 | Remote Management is set to Disabled | Medium |
| MP.JL.DODMACINT.112 | APPL-27-002260 | System Settings pane: Bluetooth includes Disabled | Medium |
| MP.JL.DODMACINT.113 | APPL-27-002270 | iCloud Freeform is set to Disabled | Medium |
| MP.JL.DODMACINT.114 | APPL-27-002271 | iPhone Mirroring is set to Disabled | Medium |
| MP.JL.DODMACINT.115 | APPL-27-003001 | System keychain certificates is set to from approved authorities | Medium |
| MP.JL.DODMACINT.116 | APPL-27-003007 | Letters and numbers in passwords is set to Required | Medium |
| MP.JL.DODMACINT.117 | APPL-27-003008 | Maximum password age is at most 180 days | Medium |
| MP.JL.DODMACINT.118 | APPL-27-003010 | Minimum password length is at least 14 characters | Medium |
| MP.JL.DODMACINT.119 | APPL-27-003011 | Special characters in passwords is at least 1 | Medium |
| MP.JL.DODMACINT.120 | APPL-27-003012 | Password hints at the login window is set to Never shown | Medium |
| MP.JL.DODMACINT.121 | APPL-27-003014 | Password hints stored on user accounts is set to None | Medium |
| MP.JL.DODMACINT.122 | APPL-27-003020 | Smart card authentication is set to Enforced | High |
| MP.JL.DODMACINT.123 | APPL-27-003030 | Use of smart cards is set to Allowed | High |
| MP.JL.DODMACINT.124 | APPL-27-003050 | Multifactor authentication for login is set to Enforced | High |
| MP.JL.DODMACINT.125 | APPL-27-003051 | Multifactor authentication for su is set to Enforced | High |
| MP.JL.DODMACINT.126 | APPL-27-003052 | Multifactor authentication for sudo is set to Enforced | High |
| MP.JL.DODMACINT.127 | APPL-27-003060 | Password pattern is set to lowercase, uppercase and a number | Medium |
| MP.JL.DODMACINT.128 | APPL-27-003070 | Minimum password age is set to 24 hours | Medium |
| MP.JL.DODMACINT.129 | APPL-27-003080 | Disabling of inactive accounts is set to after 35 days | Medium |
| MP.JL.DODMACINT.130 | APPL-27-004001 | Apple System Log file owner is set to root:wheel | Medium |
| MP.JL.DODMACINT.131 | APPL-27-004002 | Apple System Log file mode is set to 640 or stricter | Medium |
| MP.JL.DODMACINT.132 | APPL-27-004022 | sudo reauthentication is set to every time | Medium |
| MP.JL.DODMACINT.133 | APPL-27-004030 | System log file owner is set to root:wheel | Medium |
| MP.JL.DODMACINT.134 | APPL-27-004040 | System log file mode is set to 640 or stricter | Medium |
| MP.JL.DODMACINT.135 | APPL-27-004050 | install.log retention is set to 365 days | Low |
| MP.JL.DODMACINT.136 | APPL-27-004060 | sudo timestamp type is set to tty | Medium |
| MP.JL.DODMACINT.137 | APPL-27-005001 | System Integrity Protection is set to Enabled | High |
| MP.JL.DODMACINT.138 | APPL-27-005020 | Turning FileVault off is set to Not allowed | High |
| MP.JL.DODMACINT.139 | APPL-27-005050 | Application Firewall is set to Enabled | Medium |
| MP.JL.DODMACINT.140 | APPL-27-005052 | Login window prompt is set to User name and password | Medium |
| MP.JL.DODMACINT.141 | APPL-27-005054 | Setup Assistant: Touch ID includes Skipped | Medium |
| MP.JL.DODMACINT.142 | APPL-27-005055 | Setup Assistant: Screen Time includes Skipped | Medium |
| MP.JL.DODMACINT.143 | APPL-27-005056 | Setup Assistant: Unlock with Apple Watch includes Skipped | Medium |
| MP.JL.DODMACINT.144 | APPL-27-005058 | Handoff is set to Disabled | Medium |
| MP.JL.DODMACINT.145 | APPL-27-005060 | Password sharing requests from nearby devices is set to Disabled | Medium |
| MP.JL.DODMACINT.146 | APPL-27-005061 | Erase All Content and Settings is set to Disabled | Medium |
| MP.JL.DODMACINT.147 | APPL-27-005070 | Authenticated Root is set to Enabled | Medium |
| MP.JL.DODMACINT.148 | APPL-27-005080 | Software installation under /Users/ is set to Blocked | Medium |
| MP.JL.DODMACINT.149 | APPL-27-005090 | USB restricted mode is set to Enabled | Medium |
| MP.JL.DODMACINT.150 | APPL-27-005100 | Secure Boot level is set to Full | Medium |
| MP.JL.DODMACINT.151 | APPL-27-005110 | MDM enrollment is set to User Approved | High |
| MP.JL.DODMACINT.152 | APPL-27-005120 | Recovery Lock is set to Enabled | Medium |
| MP.JL.DODMACINT.153 | APPL-27-005130 | XProtect and Gatekeeper data updates is set to Installed automatically | Medium |
| MP.JL.DODMACINT.154 | APPL-27-005140 | Genmoji is set to Disabled | Medium |
| MP.JL.DODMACINT.155 | APPL-27-005150 | Image Playground is set to Disabled | Medium |
| MP.JL.DODMACINT.156 | APPL-27-005160 | Writing Tools is set to Disabled | Medium |
| MP.JL.DODMACINT.157 | APPL-27-005170 | Setup Assistant: Apple Intelligence includes Skipped | Medium |
| MP.JL.DODMACINT.158 | APPL-27-005180 | Apple Intelligence Private Cloud Compute is set to Blocked in the hosts file | Medium |
| MP.JL.DODMACINT.159 | APPL-27-005190 | External intelligence integrations is set to Disabled | Medium |
| MP.JL.DODMACINT.160 | APPL-27-005200 | Sign-in to external intelligence services is set to Disabled | Medium |
| MP.JL.DODMACINT.161 | APPL-27-006000 | macOS version is set to Supported by Apple | High |
| MP.JL.DODMACINT.162 | APPL-27-999999 | Security updates is set to installed within 30 days | High |
