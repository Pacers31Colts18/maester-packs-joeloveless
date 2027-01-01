# CIS Apple MacOS 27 Golden Gate Intune Benchmark

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the Level 1 recommendations of
the [CIS Apple MacOS 27 Golden Gate Intune Benchmark](https://www.cissecurity.org/benchmark/apple_macos_ios_intune) v1.0.0. One test per setting; tests are numbered in the order they were added (MP.JL.CISMACINT.L1.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/cis-macos-intune-l1
    Connect-Maester
    Invoke-Maester -Pack JL.CISMACINT.L1

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./cis-macos-intune-l1 | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/cis-intune-macos-l1.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## cis-macos-intune-l1 <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.CISMACINT.L1.001 | Accounts.1 | Disable Guest Account is set to True | Medium |
| MP.JL.CISMACINT.L1.002 | ExternalIntelligence.1 | Allow Sign In is set to False | Medium |
| MP.JL.CISMACINT.L1.003 | ExternalIntelligence.2 | Enabled is set to False | Medium |
| MP.JL.CISMACINT.L1.004 | Intelligence.1 | Allow Apple Intelligence Report is set to False | Medium |
| MP.JL.CISMACINT.L1.005 | Intelligence.2 | Allow Genmoji is set to False | Medium |
| MP.JL.CISMACINT.L1.006 | Intelligence.3 | Allow Image Playground is set to False | Medium |
| MP.JL.CISMACINT.L1.007 | Intelligence.4 | Allow Writing Tools is set to False | Medium |
| MP.JL.CISMACINT.L1.008 | Intelligence.5 | Allow Smart Replies is set to False | Medium |
| MP.JL.CISMACINT.L1.009 | Intelligence.6 | Allow Summary is set to False | Medium |
| MP.JL.CISMACINT.L1.010 | Intelligence.7 | Allow Transcription is set to False | Medium |
| MP.JL.CISMACINT.L1.011 | Intelligence.8 | Allow Transcription Summary is set to False | Medium |
| MP.JL.CISMACINT.L1.012 | Intelligence.9 | Allow Summary is set to False | Medium |
| MP.JL.CISMACINT.L1.013 | Intelligence.10 | Force On Device Only Dictation is set to True | Medium |
| MP.JL.CISMACINT.L1.014 | Passcode.1 | Automatic Device Lock is at most 15 minutes | High |
| MP.JL.CISMACINT.L1.015 | Passcode.2 | ANY is set to Not contain "CIS" or other work related terms. | Medium |
| MP.JL.CISMACINT.L1.016 | Passcode.3 | Description is set to default | Medium |
| MP.JL.CISMACINT.L1.017 | Passcode.4 | Regex is set to (?i)^(?!.*(password\|cis\|example)).* | Medium |
| MP.JL.CISMACINT.L1.018 | Passcode.5 | Failed Attempts Reset In Minutes is at least 15 | Medium |
| MP.JL.CISMACINT.L1.019 | Passcode.6 | Maximum Grace Period is set to 0 | Medium |
| MP.JL.CISMACINT.L1.020 | Passcode.7 | Maximum Number of Failed Attempts is at most 5 | Medium |
| MP.JL.CISMACINT.L1.021 | Passcode.8 | Maximum Passcode Age In Days is at most 365 days, but not 0 | Medium |
| MP.JL.CISMACINT.L1.022 | Passcode.9 | Minimum Passcode Length is at least 15 | Medium |
| MP.JL.CISMACINT.L1.023 | Passcode.10 | Passcode Reuse Limit is at least 24 | Medium |
| MP.JL.CISMACINT.L1.024 | Passcode.11 | Require Alphanumeric Passcode is set to Enabled | Medium |
| MP.JL.CISMACINT.L1.025 | Passcode.12 | Require Passcode on Device is set to True | Medium |
| MP.JL.CISMACINT.L1.026 | Siri.1 | Enabled is set to False | Medium |
| MP.JL.CISMACINT.L1.027 | SoftwareUpdateEnforceLatest.1 | Enforce Latest Software Update Version is set to True | High |
| MP.JL.CISMACINT.L1.028 | SoftwareUpdateEnforceLatest.2 | Enforce Latest Software Update Version: Delay In Days is set to True: 0 | High |
| MP.JL.CISMACINT.L1.029 | SoftwareUpdateEnforceLatest.3 | Enforce Latest Software Update Version: Install Time is set to True: 02:00 | High |
| MP.JL.CISMACINT.L1.030 | SoftwareUpdate.1 | Allow Standard User OS Updates is set to Allowed | High |
| MP.JL.CISMACINT.L1.031 | SoftwareUpdate.2 | Download is set to AlwaysOn | High |
| MP.JL.CISMACINT.L1.032 | SoftwareUpdate.3 | Install OS Updates is set to Always On | High |
| MP.JL.CISMACINT.L1.033 | SoftwareUpdate.4 | Install Security Update is set to AlwaysOn | High |
| MP.JL.CISMACINT.L1.034 | SoftwareUpdate.5 | Enable is set to True | High |
| MP.JL.CISMACINT.L1.035 | SoftwareUpdate.6 | Enable Rollback is set to False | High |
| MP.JL.CISMACINT.L1.036 | SoftwareUpdate.7 | Notifications is set to Enabled | High |
| MP.JL.CISMACINT.L1.037 | FileVault.1 | Defer is set to Enabled | High |
| MP.JL.CISMACINT.L1.038 | FileVault.2 | Defer Force At User Login Max Bypass Attempts is set to 0 | High |
| MP.JL.CISMACINT.L1.039 | FileVault.3 | Enable is set to On | High |
| MP.JL.CISMACINT.L1.040 | FileVault.4 | Force Enable In Setup Assistant is set to True | High |
| MP.JL.CISMACINT.L1.041 | FileVault.5 | Show Recovery Key is set to Disabled | High |
| MP.JL.CISMACINT.L1.042 | FileVault.6 | User Enters Missing Info is set to True | High |
| MP.JL.CISMACINT.L1.043 | FileVaultOptions.1 | Prevent FileVault From Being Disabled is set to True | High |
| MP.JL.CISMACINT.L1.044 | LoginWindowBehavior.1 | Show Full Name is set to True | Medium |
| MP.JL.CISMACINT.L1.045 | LoginWindowLoginItems.1 | Disable Login Items Suppression is set to True | Medium |
| MP.JL.CISMACINT.L1.046 | Firewall.1 | Enable Firewall is set to True | High |
| MP.JL.CISMACINT.L1.047 | Firewall.2 | Enable Stealth Mode is set to True | High |
| MP.JL.CISMACINT.L1.048 | Restrictions.1 | Allow Activity Continuation is set to False | Medium |
| MP.JL.CISMACINT.L1.049 | Restrictions.2 | Allow Air Play Incoming Requests is set to False | Medium |
| MP.JL.CISMACINT.L1.050 | Restrictions.3 | Allow AirDrop is set to False | Medium |
| MP.JL.CISMACINT.L1.051 | Restrictions.4 | Allow Apple Personalized Advertising is set to False | Medium |
| MP.JL.CISMACINT.L1.052 | Restrictions.5 | Allow ARD Remote Management Modification is set to False | Medium |
| MP.JL.CISMACINT.L1.053 | Restrictions.6 | Allow Auto Unlock is set to False | Medium |
| MP.JL.CISMACINT.L1.054 | Restrictions.7 | Allow Bluetooth Sharing Modification is set to False | Medium |
| MP.JL.CISMACINT.L1.055 | Restrictions.8 | Allow Cloud Address Book is set to False | Medium |
| MP.JL.CISMACINT.L1.056 | Restrictions.9 | Allow Cloud Bookmarks is set to False | Medium |
| MP.JL.CISMACINT.L1.057 | Restrictions.10 | Allow Cloud Calendar is set to False | Medium |
| MP.JL.CISMACINT.L1.058 | Restrictions.11 | Allow Cloud Desktop And Documents is set to False | Medium |
| MP.JL.CISMACINT.L1.059 | Restrictions.12 | Allow Cloud Document Sync is set to False | Medium |
| MP.JL.CISMACINT.L1.060 | Restrictions.13 | Allow Cloud Freeform is set to False | Medium |
| MP.JL.CISMACINT.L1.061 | Restrictions.14 | Allow Cloud Keychain Sync is set to False | Medium |
| MP.JL.CISMACINT.L1.062 | Restrictions.15 | Allow Cloud Mail is set to False | Medium |
| MP.JL.CISMACINT.L1.063 | Restrictions.16 | Allow Cloud Notes is set to False | Medium |
| MP.JL.CISMACINT.L1.064 | Restrictions.17 | Allow Cloud Photo Library is set to False | Medium |
| MP.JL.CISMACINT.L1.065 | Restrictions.18 | Allow Cloud Reminders is set to False | Medium |
| MP.JL.CISMACINT.L1.066 | Restrictions.19 | Allow Device Name Modification is set to False | Medium |
| MP.JL.CISMACINT.L1.067 | Restrictions.20 | Allow Diagnostic Submission is set to False | Medium |
| MP.JL.CISMACINT.L1.068 | Restrictions.21 | Allow Erase Content And Settings is set to False | Medium |
| MP.JL.CISMACINT.L1.069 | Restrictions.22 | Allow File Sharing Modification is set to False | Medium |
| MP.JL.CISMACINT.L1.070 | Restrictions.23 | Allow Find My Friends is set to False | Medium |
| MP.JL.CISMACINT.L1.071 | Restrictions.24 | Allow Internet Sharing Modification is set to False | Medium |
| MP.JL.CISMACINT.L1.072 | Restrictions.25 | Allow iPhone Mirroring is set to False | Medium |
| MP.JL.CISMACINT.L1.073 | Restrictions.26 | Allow iTunes File Sharing is set to False | Medium |
| MP.JL.CISMACINT.L1.074 | Restrictions.27 | Allow Local User Creation is set to False | Medium |
| MP.JL.CISMACINT.L1.075 | Restrictions.28 | Allow Media Sharing Modification is set to False | Medium |
| MP.JL.CISMACINT.L1.076 | Restrictions.29 | Allow Multiplayer Gaming is set to False | Medium |
| MP.JL.CISMACINT.L1.077 | Restrictions.30 | Allow Password Proximity Requests is set to False | Medium |
| MP.JL.CISMACINT.L1.078 | Restrictions.31 | Allow Password Sharing is set to False | Medium |
| MP.JL.CISMACINT.L1.079 | Restrictions.32 | Allow Printer Sharing Modification is set to False | Medium |
| MP.JL.CISMACINT.L1.080 | Restrictions.33 | Allow Startup Disk Modification is set to False | Medium |
| MP.JL.CISMACINT.L1.081 | Restrictions.34 | Allow UI Configuration Profile Installation is set to False | Medium |
| MP.JL.CISMACINT.L1.082 | Restrictions.35 | Allow Universal Control is set to False | Medium |
| MP.JL.CISMACINT.L1.083 | EnergySaver.1 | Display Sleep Timer is at most 10 minutes, but not 0 | Medium |
| MP.JL.CISMACINT.L1.084 | EnergySaver.2 | System Sleep Timer is at most 15 minutes, but not 0 | Medium |
| MP.JL.CISMACINT.L1.085 | EnergySaver.3 | Wake on LAN is set to False | Medium |
| MP.JL.CISMACINT.L1.086 | EnergySaver.4 | Wake On Modem Ring is set to False | Medium |
| MP.JL.CISMACINT.L1.087 | EnergySaver.5 | Destroy FV Key On Standby is set to True | High |
| MP.JL.CISMACINT.L1.088 | EnergySaver.6 | Display Sleep Timer is at most 10 minutes, but not 0 | Medium |
| MP.JL.CISMACINT.L1.089 | EnergySaver.7 | System Sleep Timer is at most 15 minutes, but not 0 | Medium |
| MP.JL.CISMACINT.L1.090 | EnergySaver.8 | Wake on LAN is set to False | Medium |
| MP.JL.CISMACINT.L1.091 | EnergySaver.9 | Wake On Modem Ring is set to False | Medium |
| MP.JL.CISMACINT.L1.092 | EnergySaver.10 | Display Sleep Timer is at most 10 minutes, but not 0 | Medium |
| MP.JL.CISMACINT.L1.093 | EnergySaver.11 | System Sleep Timer is at most 15 minutes, but not 0 | Medium |
| MP.JL.CISMACINT.L1.094 | EnergySaver.12 | Wake on LAN is set to False | Medium |
| MP.JL.CISMACINT.L1.095 | EnergySaver.13 | Wake On Modem Ring is set to False | Medium |
| MP.JL.CISMACINT.L1.096 | Screensaver.1 | Ask For Password is set to True | Medium |
| MP.JL.CISMACINT.L1.097 | Screensaver.2 | Module Name is set to Ask For Password Module Name | Medium |
| MP.JL.CISMACINT.L1.098 | SystemExtensions.1 | Allow User Overrides is set to False | Medium |
| MP.JL.CISMACINT.L1.099 | SystemPolicyControl.1 | Allow Identified Developers is set to True | Medium |
| MP.JL.CISMACINT.L1.100 | SystemPolicyControl.2 | Enable Assessment is set to True | Medium |
| MP.JL.CISMACINT.L1.101 | SystemPolicyControl.3 | Enable XProtect Malware Upload is set to Disabled | Medium |
| MP.JL.CISMACINT.L1.102 | SystemPolicyManaged.1 | Disable Override is set to True | Medium |
| MP.JL.CISMACINT.L1.103 | Passcode.13 | Change At Next Auth is set to Enabled | High |
