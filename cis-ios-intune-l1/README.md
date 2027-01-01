# CIS Apple iOS 27 and iPadOS 27 Intune Benchmark

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the Level 1 recommendations of
the [CIS Apple iOS 27 and iPadOS 27 Intune Benchmark](https://www.cissecurity.org/benchmark/apple_macos_ios_intune) v1.0.0. One test per setting; tests are numbered in the order they were added (MP.JL.CISIOSINT.L1.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/cis-ios-intune-l1
    Connect-Maester
    Invoke-Maester -Pack JL.CISIOSINT.L1

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./cis-ios-intune-l1 | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/cis-intune-ios-l1.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## cis-ios-intune-l1 <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.CISIOSINT.L1.001 | Passcode.1 | Automatic Device Lock is at most 2 minutes | High |
| MP.JL.CISIOSINT.L1.002 | Passcode.2 | Maximum Grace Period is set to 0 | High |
| MP.JL.CISIOSINT.L1.003 | Passcode.3 | Minimum Passcode Length is at least 6 | High |
| MP.JL.CISIOSINT.L1.004 | Passcode.4 | Require Complex Passcode is set to True | High |
| MP.JL.CISIOSINT.L1.005 | Passcode.5 | Require Passcode on Device is set to True | High |
| MP.JL.CISIOSINT.L1.006 | SafariBrowser.1 | Allow Disabling Fraud Warning is set to Blocked | Medium |
| MP.JL.CISIOSINT.L1.007 | Siri.1 | Allow While Locked is set to False | Medium |
| MP.JL.CISIOSINT.L1.008 | Restrictions.1 | Allow Activity Continuation is set to False | Medium |
| MP.JL.CISIOSINT.L1.009 | Restrictions.2 | Allow AirPrint iBeacon Discovery is set to False | Medium |
| MP.JL.CISIOSINT.L1.010 | Restrictions.3 | Allow App Installation is set to False | Medium |
| MP.JL.CISIOSINT.L1.011 | Restrictions.4 | Allow Apple Personalized Advertising is set to False | Medium |
| MP.JL.CISIOSINT.L1.012 | Restrictions.5 | Allow Auto Unlock is set to False | Medium |
| MP.JL.CISIOSINT.L1.013 | Restrictions.6 | Allow Cloud Backup is set to False | Medium |
| MP.JL.CISIOSINT.L1.014 | Restrictions.7 | Allow Cloud Document Sync is set to False | Medium |
| MP.JL.CISIOSINT.L1.015 | Restrictions.8 | Allow Cloud Keychain Sync is set to False | Medium |
| MP.JL.CISIOSINT.L1.016 | Restrictions.9 | Allow Cloud Photo Library is set to False | Medium |
| MP.JL.CISIOSINT.L1.017 | Restrictions.10 | Allow Device Name Modification is set to False | Medium |
| MP.JL.CISIOSINT.L1.018 | Restrictions.11 | Allow Diagnostic Submission is set to False | Medium |
| MP.JL.CISIOSINT.L1.019 | Restrictions.12 | Allow Enterprise App Trust is set to False | Medium |
| MP.JL.CISIOSINT.L1.020 | Restrictions.13 | Allow Enterprise Book Backup is set to False | Medium |
| MP.JL.CISIOSINT.L1.021 | Restrictions.14 | Allow Enterprise Book Metadata Sync is set to False | Medium |
| MP.JL.CISIOSINT.L1.022 | Restrictions.15 | Allow Erase Content And Settings is set to False | Medium |
| MP.JL.CISIOSINT.L1.023 | Restrictions.16 | Allow Files Network Drive Access is set to False | Medium |
| MP.JL.CISIOSINT.L1.024 | Restrictions.17 | Allow Files USB Drive Access is set to False | Medium |
| MP.JL.CISIOSINT.L1.025 | Restrictions.18 | Allow Lock Screen Control Center is set to False | Medium |
| MP.JL.CISIOSINT.L1.026 | Restrictions.19 | Allow Lock Screen Today View is set to False | Medium |
| MP.JL.CISIOSINT.L1.027 | Restrictions.20 | Allow Managed Apps Cloud Sync is set to False | Medium |
| MP.JL.CISIOSINT.L1.028 | Restrictions.21 | Allow Open From Managed To Unmanaged is set to False | Medium |
| MP.JL.CISIOSINT.L1.029 | Restrictions.22 | Allow Passbook While Locked is set to False | Medium |
| MP.JL.CISIOSINT.L1.030 | Restrictions.23 | Allow Password Proximity Requests is set to False | Medium |
| MP.JL.CISIOSINT.L1.031 | Restrictions.24 | Allow Password Sharing is set to False | Medium |
| MP.JL.CISIOSINT.L1.032 | Restrictions.25 | Allow Screen Shot is set to False | Medium |
| MP.JL.CISIOSINT.L1.033 | Restrictions.26 | Allow Shared Stream is set to False | Medium |
| MP.JL.CISIOSINT.L1.034 | Restrictions.27 | Allow UI Configuration Profile Installation is set to False | Medium |
| MP.JL.CISIOSINT.L1.035 | Restrictions.28 | Allow VPN Creation is set to False | Medium |
| MP.JL.CISIOSINT.L1.036 | Restrictions.29 | Force AirDrop Unmanaged is set to True | Medium |
| MP.JL.CISIOSINT.L1.037 | Restrictions.30 | Force AirPlay Outgoing Requests Pairing Password is set to True | Medium |
| MP.JL.CISIOSINT.L1.038 | Restrictions.31 | Force Authentication Before Auto Fill is set to True | Medium |
| MP.JL.CISIOSINT.L1.039 | Restrictions.32 | Force Automatic Date And Time is set to True | Medium |
| MP.JL.CISIOSINT.L1.040 | Restrictions.33 | Force Encrypted Backup is set to True | High |
| MP.JL.CISIOSINT.L1.041 | Restrictions.34 | Force Limit Ad Tracking is set to True | Medium |
| MP.JL.CISIOSINT.L1.042 | Restrictions.35 | Force Watch Wrist Detection is set to True | Medium |
| MP.JL.CISIOSINT.L1.043 | Restrictions.36 | Require Managed Pasteboard is set to True | Medium |
| MP.JL.CISIOSINT.L1.044 | LockScreenMessage.1 | Lock Screen Footnote is configured | High |
