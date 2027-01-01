# CIS Intune for Microsoft Defender Antivirus Benchmark

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the Level 1 recommendations of
the [CIS Intune for Microsoft Defender Antivirus Benchmark v1.0.1](https://www.cisecurity.org/benchmark/intune) . One test per setting; tests are numbered in the order they were added (MP.JL.CISDEFINT.L1.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/cis-defender-intune-l1
    Connect-Maester
    Invoke-Maester -Pack JL.CISDEFINT.L1

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./cis-defender-intune-l1 | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/cis-intune-defint-l1.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## cis-defender-intune-l1 <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.CISDEFINT.L1.001 | MAPS.1 | Configure local setting override for reporting to Microsoft MAPS is set to Disabled | Medium |
| MP.JL.CISDEFINT.L1.002 | MAPS.2 | Configure the 'Block at First Sight' feature is set to Enabled | Medium |
| MP.JL.CISDEFINT.L1.003 | RealTimeProtection.1 | Turn on process scanning whenever real-time protection is enabled is set to Enabled | Medium |
| MP.JL.CISDEFINT.L1.004 | MicrosoftDefenderAntivirus.1 | Turn off routine remediation is set to Disabled | Medium |
| MP.JL.CISDEFINT.L1.005 | Defender.1 | Allow Archive Scanning is set to Allowed. Scans the archive files. | Medium |
| MP.JL.CISDEFINT.L1.006 | Defender.2 | Allow Behavior Monitoring is set to Allowed. Turns on real-time behavior monitoring. | Medium |
| MP.JL.CISDEFINT.L1.007 | Defender.3 | Allow Cloud Protection is set to Allowed. Turns on Cloud Protection. | Medium |
| MP.JL.CISDEFINT.L1.008 | Defender.4 | Allow Email Scanning is set to Allowed. Turns on email scanning. | Medium |
| MP.JL.CISDEFINT.L1.009 | Defender.5 | Allow Full Scan Removable Drive Scanning is set to Allowed. Scans removable drives. | Medium |
| MP.JL.CISDEFINT.L1.010 | Defender.6 | Allow On Access Protection is set to Allowed. | Medium |
| MP.JL.CISDEFINT.L1.011 | Defender.7 | Allow Realtime Monitoring is set to Allowed. Turns on and runs the real-time monitoring service. | Medium |
| MP.JL.CISDEFINT.L1.012 | Defender.8 | Allow scanning of all downloaded files and attachments is set to Allowed. | Medium |
| MP.JL.CISDEFINT.L1.013 | Defender.9 | Allow Script Scanning is set to Allowed. | Medium |
| MP.JL.CISDEFINT.L1.014 | Defender.10 | Block abuse of exploited vulnerable signed drivers (Device) is set to Block | Medium |
| MP.JL.CISDEFINT.L1.015 | Defender.11 | Block Adobe Reader from creating child processes is set to Block | Medium |
| MP.JL.CISDEFINT.L1.016 | Defender.12 | Block all Office applications from creating child processes is set to Audit or Block | Medium |
| MP.JL.CISDEFINT.L1.017 | Defender.13 | Block credential stealing from the Windows local security authority subsystem is set to Block | Medium |
| MP.JL.CISDEFINT.L1.018 | Defender.14 | Block executable content from email client and webmail is set to Block | Medium |
| MP.JL.CISDEFINT.L1.019 | Defender.15 | Block executable files from running unless they meet a prevalence, age, or trusted list criterion is set to Audit or Block | Medium |
| MP.JL.CISDEFINT.L1.020 | Defender.16 | Block execution of potentially obfuscated scripts is set to Audit or Block | Medium |
| MP.JL.CISDEFINT.L1.021 | Defender.17 | Block JavaScript or VBScript from launching downloaded executable content is set to Block | Medium |
| MP.JL.CISDEFINT.L1.022 | Defender.18 | Block Office applications from creating executable content is set to Block | Medium |
| MP.JL.CISDEFINT.L1.023 | Defender.19 | Block Office applications from injecting code into other processes is set to Block | Medium |
| MP.JL.CISDEFINT.L1.024 | Defender.20 | Block Office communication application from creating child processes is set to Audit or Block | Medium |
| MP.JL.CISDEFINT.L1.025 | Defender.21 | Block persistence through WMI event subscription is set to Block | Medium |
| MP.JL.CISDEFINT.L1.026 | Defender.22 | Block process creations originating from PSExec and WMI commands is set to Audit or Block | Medium |
| MP.JL.CISDEFINT.L1.027 | Defender.23 | Block rebooting machine in Safe Mode is set to Block | Medium |
| MP.JL.CISDEFINT.L1.028 | Defender.24 | Block untrusted and unsigned processes that run from USB is set to Block | Medium |
| MP.JL.CISDEFINT.L1.029 | Defender.25 | Block Win32 API calls from Office macros is set to Block | Medium |
| MP.JL.CISDEFINT.L1.030 | Defender.26 | Use advanced protection against ransomware is set to Audit or Block | Medium |
| MP.JL.CISDEFINT.L1.031 | Defender.27 | Check For Signatures Before Running Scan is set to Enabled | Medium |
| MP.JL.CISDEFINT.L1.032 | Defender.28 | Cloud Block Level is set to High, High Plus, or Zero Tolerance | Medium |
| MP.JL.CISDEFINT.L1.033 | Defender.29 | Cloud Extended Timeout is at least 1 | Medium |
| MP.JL.CISDEFINT.L1.034 | Defender.30 | Days Until Aggressive Catchup Quick Scan is set to 7 | Medium |
| MP.JL.CISDEFINT.L1.035 | Defender.31 | Enable Dynamic Signature Dropped Event Reporting is set to Dynamic Security intelligence update events will be reported. | Medium |
| MP.JL.CISDEFINT.L1.036 | Defender.32 | Enable File Hash Computation is set to Enable | Medium |
| MP.JL.CISDEFINT.L1.037 | Defender.33 | Enable Network Protection is set to Enabled (block mode) | Medium |
| MP.JL.CISDEFINT.L1.038 | Defender.34 | Hide Exclusions From Local Users is set to If you enable this setting, local users will no longer be able to see the exclusion list in Windows Security App or via PowerShell. | Medium |
| MP.JL.CISDEFINT.L1.039 | Defender.35 | Oobe Enable Rtp And Sig Update is set to If you enable this setting, real-time protection and Security Intelligence Updates are enabled during OOBE. | Medium |
| MP.JL.CISDEFINT.L1.040 | Defender.36 | PUA Protection is set to PUA Protection on. Detected items are blocked. They will show in history along with other threats. | Medium |
| MP.JL.CISDEFINT.L1.041 | Defender.37 | Quick Scan Include Exclusions is set to If you set this setting to 1, all files and directories that are excluded from real-time protection using contextual exclusions are scanned during a quick scan. | Medium |
| MP.JL.CISDEFINT.L1.042 | Defender.38 | Real Time Scan Direction is set to Monitor all files (bi-directional). | Medium |
| MP.JL.CISDEFINT.L1.043 | Defender.39 | Remote Encryption Protection Configured State is set to Audit or Block | Medium |
| MP.JL.CISDEFINT.L1.044 | Defender.40 | Scan Parameter is set to Quick scan or Full scan | Medium |
| MP.JL.CISDEFINT.L1.045 | Defender.41 | Schedule Quick Scan Time is set to 120 | Medium |
| MP.JL.CISDEFINT.L1.046 | Defender.42 | Schedule Scan Day is set to Every day | Medium |
| MP.JL.CISDEFINT.L1.047 | Defender.43 | Schedule Scan Time is set to 120 | Medium |
| MP.JL.CISDEFINT.L1.048 | Defender.44 | Signature Update Interval is at most 4 hours, but not 0 | Medium |
| MP.JL.CISDEFINT.L1.049 | Defender.45 | Submit Samples Consent is set to Send safe samples automatically or Send all samples automatically | Medium |
| MP.JL.CISDEFINT.L1.050 | Defender.46 | Remediation action for High severity threats is set to Quarantine, Remove, or Block | Medium |
| MP.JL.CISDEFINT.L1.051 | Defender.47 | Remediation action for Moderate severity threats is set to Quarantine, Remove, or Block | Medium |
| MP.JL.CISDEFINT.L1.052 | Defender.48 | Remediation action for Severe threats is set to Quarantine, Remove, or Block | Medium |
