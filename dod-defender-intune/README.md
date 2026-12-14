# DoD Microsoft Defender Antivirus STIG

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [DoD Microsoft Defender Antivirus STIG](https://ncp.nist.gov/checklist/807) v2.10. One test per setting; tests are numbered in the order they were added (MP.JL.DODDEFINT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/dod-defender-intune
    Connect-Maester
    Invoke-Maester -Pack JL.DODDEFINT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./dod-defender-intune | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/dod-defint.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## dod-defender-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.DODDEFINT.001 | Defender.1 | Block credential stealing from the Windows local security authority subsystem is set to Block | Medium |
| MP.JL.DODDEFINT.002 | Defender.2 | Block untrusted and unsigned processes that run from USB is set to Block | Medium |
| MP.JL.DODDEFINT.003 | Defender.3 | Use advanced protection against ransomware is set to Block | Medium |
| MP.JL.DODDEFINT.004 | Defender.4 | Block process creations originating from PSExec and WMI commands is set to Block | Medium |
| MP.JL.DODDEFINT.005 | Defender.5 | Block persistence through WMI event subscription is set to Block | Medium |
| MP.JL.DODDEFINT.006 | Defender.6 | Block executable files from running unless they meet a prevalence, age, or trusted list criterion is set to Block | Medium |
| MP.JL.DODDEFINT.007 | Defender.7 | Block Office communication application from creating child processes is set to Block | Medium |
| MP.JL.DODDEFINT.008 | Defender.8 | Block abuse of exploited vulnerable signed drivers (Device) is set to Block | Medium |
| MP.JL.DODDEFINT.009 | Defender.9 | Block Win32 API calls from Office macros is set to Block | Medium |
| MP.JL.DODDEFINT.010 | Defender.10 | Block Office applications from injecting code into other processes is set to Block | Medium |
| MP.JL.DODDEFINT.011 | Defender.11 | Block Office applications from creating executable content is set to Block | Medium |
| MP.JL.DODDEFINT.012 | Defender.12 | Block JavaScript or VBScript from launching downloaded executable content is set to Block | Medium |
| MP.JL.DODDEFINT.013 | Defender.13 | Block execution of potentially obfuscated scripts is set to Block | Medium |
| MP.JL.DODDEFINT.014 | Defender.14 | Block executable content from email client and webmail is set to Block | Medium |
| MP.JL.DODDEFINT.015 | Defender.15 | Block all Office applications from creating child processes is set to Block | Medium |
| MP.JL.DODDEFINT.016 | Defender.16 | Block Adobe Reader from creating child processes is set to Block | Medium |
| MP.JL.DODDEFINT.017 | Defender.17 | Attack Surface Reduction Only Exclusions is set to C:\Windows\System32\SecEdit.exe | Medium |
| MP.JL.DODDEFINT.018 | MicrosoftDefenderAntivirus.1 | Configure local administrator merge behavior for lists is set to Enabled | Medium |
| MP.JL.DODDEFINT.019 | Exclusions.1 | Path Exclusions is set to Disabled | Medium |
| MP.JL.DODDEFINT.020 | Exclusions.2 | Process Exclusions is set to Disabled | Medium |
| MP.JL.DODDEFINT.021 | Exclusions.3 | Turn off Auto Exclusions is set to Disabled | Medium |
| MP.JL.DODDEFINT.022 | MAPS.1 | Configure the 'Block at First Sight' feature is set to Enabled | Medium |
| MP.JL.DODDEFINT.023 | MAPS.2 | Join Microsoft MAPS is set to Enabled | Medium |
| MP.JL.DODDEFINT.024 | MAPS.3 | Join Microsoft MAPS: Join Microsoft MAPS is set to Enabled: Advanced MAPS | Medium |
| MP.JL.DODDEFINT.025 | MpEngine.1 | Enable file hash computation feature is set to Enabled | Medium |
| MP.JL.DODDEFINT.026 | MicrosoftDefenderAntivirus.2 | Randomize scheduled task times is set to Enabled | Medium |
| MP.JL.DODDEFINT.027 | Scan.1 | Scan packed executables is set to Enabled | Medium |
| MP.JL.DODDEFINT.028 | Scan.2 | Scan removable drives is set to Enabled | Medium |
| MP.JL.DODDEFINT.029 | Scan.3 | Specify the day of the week to run a scheduled scan is set to Enabled | Medium |
| MP.JL.DODDEFINT.030 | Scan.4 | Specify the day of the week to run a scheduled scan: Specify the day of the week to run a scheduled scan is set to Enabled: Every Day | Medium |
| MP.JL.DODDEFINT.031 | Scan.5 | Turn on e-mail scanning is set to Enabled | Medium |
| MP.JL.DODDEFINT.032 | Scan.6 | Turn on heuristics is set to Enabled | Medium |
| MP.JL.DODDEFINT.033 | SecurityIntelligenceUpdates.1 | Define the number of days before spyware security intelligence is considered out of date is set to Enabled | Medium |
| MP.JL.DODDEFINT.034 | SecurityIntelligenceUpdates.2 | Define the number of days before spyware security intelligence is considered out of date: Define the number of days before spyware security intelligence is considered out of date is set to Enabled: 7 | Medium |
| MP.JL.DODDEFINT.035 | SecurityIntelligenceUpdates.3 | Define the number of days before virus security intelligence is considered out of date is set to Enabled | Medium |
| MP.JL.DODDEFINT.036 | SecurityIntelligenceUpdates.4 | Define the number of days before virus security intelligence is considered out of date: Define the number of days before virus security intelligence is considered out of date is set to Enabled: 7 | Medium |
| MP.JL.DODDEFINT.037 | SecurityIntelligenceUpdates.5 | Specify the day of the week to check for security intelligence updates is set to Enabled | Medium |
| MP.JL.DODDEFINT.038 | SecurityIntelligenceUpdates.6 | Specify the day of the week to check for security intelligence updates: Specify the day of the week to check for security intelligence updates is set to Enabled: Every Day | Medium |
| MP.JL.DODDEFINT.039 | Defender.18 | Allow Script Scanning is set to Allowed. | Medium |
| MP.JL.DODDEFINT.040 | Defender.19 | Allow Switch To Async Inspection is set to Allow switching to asynchronous inspection | Medium |
| MP.JL.DODDEFINT.041 | Defender.20 | Cloud Block Level is set to High, High Plus, or Zero Tolerance | Medium |
| MP.JL.DODDEFINT.042 | Defender.21 | Cloud Extended Timeout is set to 50 | Medium |
| MP.JL.DODDEFINT.043 | Defender.22 | Enable Convert Warn To Block is set to Warn verdicts are converted to block | Medium |
| MP.JL.DODDEFINT.044 | Defender.23 | Enable Dynamic Signature Dropped Event Reporting is set to Dynamic Security intelligence update events will be reported. | Medium |
| MP.JL.DODDEFINT.045 | Defender.24 | Enable Network Protection is set to Enabled (block mode) | Medium |
| MP.JL.DODDEFINT.046 | Defender.25 | Hide Exclusions From Local Admins is set to If you enable this setting, local admins will no longer be able to see the exclusion list in Windows Security App or via PowerShell. | Medium |
| MP.JL.DODDEFINT.047 | Defender.26 | Hide Exclusions From Local Users is set to If you enable this setting, local users will no longer be able to see the exclusion list in Windows Security App or via PowerShell. | Medium |
| MP.JL.DODDEFINT.048 | Defender.27 | Oobe Enable Rtp And Sig Update is set to If you enable this setting, real-time protection and Security Intelligence Updates are enabled during OOBE. | Medium |
| MP.JL.DODDEFINT.049 | Defender.28 | PUA Protection is set to PUA Protection on. Detected items are blocked. They will show in history along with other threats. | Medium |
| MP.JL.DODDEFINT.050 | Defender.29 | Quick Scan Include Exclusions is set to If you set this setting to 1, all files and directories that are excluded from real-time protection using contextual exclusions are scanned during a quick scan. | Medium |
| MP.JL.DODDEFINT.051 | Defender.30 | Submit Samples Consent is set to Send safe samples automatically. | Medium |
| MP.JL.DODDEFINT.052 | Defender.31 | Remediation action for High severity threats is set to Quarantine. Moves files to quarantine. | Medium |
| MP.JL.DODDEFINT.053 | Defender.32 | Remediation action for Low severity threats is set to Quarantine. Moves files to quarantine. | Medium |
| MP.JL.DODDEFINT.054 | Defender.33 | Remediation action for Moderate severity threats is set to Quarantine. Moves files to quarantine. | Medium |
| MP.JL.DODDEFINT.055 | Defender.34 | Remediation action for Severe threats is set to Quarantine. Moves files to quarantine. | Medium |
| MP.JL.DODDEFINT.056 | WindowsDefenderSecurityCenter.1 | Disable Family UI is set to (Enable) The users cannot see the display of the family options area in Windows Defender Security Center. | Medium |
