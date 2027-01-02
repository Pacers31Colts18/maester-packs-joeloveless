# Joe Loveless Maester Packs

[Maester Packs](https://maester.dev/docs/packs) that check Intune policy configuration against security baselines.
One pack per baseline profile, one test per setting. Every pack needs Maester 3.0 or later.

## Packs

### Microsoft

| Pack | Folder | Code | Checks |
| --- | --- | --- | --- |
| Microsoft Security Baseline for Windows 10 and later - 26H2 | [msft-win11-intune](msft-win11-intune/README.md) | `JL.MSFTW11INT` | Microsoft Security Baseline for Windows 10 and later - 26H2 v1.0 |
| Microsoft Security Baseline for Microsoft Edge - v139 | [msft-edge-intune](msft-edge-intune/README.md) | `JL.MSFTEDGINT` | Microsoft Security Baseline for Microsoft Edge - v139 v139 |
| Microsoft 365 Apps for Enterprise Security Baseline | [msft-m365-intune](msft-m365-intune/README.md) | `JL.MSFT365INT` | Microsoft 365 Apps for Enterprise Security Baseline v2512 |
| Microsoft Defender for Endpoint Security Baseline - v24H1 | [msft-defender-intune](msft-defender-intune/README.md) | `JL.MSFTDEFINT` | Microsoft Defender for Endpoint Security Baseline - v24H1 |

### Center for Internet Security

| Pack | Folder | Code | Checks |
| --- | --- | --- | --- |
| CIS Windows 11 Intune L1 | [cis-win11-intune-l1](cis-win11-intune-l1/README.md) | `JL.CISW11INT.L1` | CIS Microsoft Intune for Windows 11 Benchmark v5.0.0, Level 1 |
| CIS Windows 11 Intune BL | [cis-win11-intune-bl](cis-win11-intune-bl/README.md) | `JL.CISW11INT.BL` | CIS Microsoft Intune for Windows 11 Benchmark v5.0.0, BL |
| CIS Intune for Microsoft Defender Antivirus Benchmark | [cis-defender-intune-l1](cis-defender-intune-l1/README.md) | `JL.CISDEFINT.L1` | CIS Intune for Microsoft Defender Antivirus Benchmark v1.0.1, Level 1 |
| CIS Microsoft Intune for Edge Benchmark | [cis-edge-intune-l1](cis-edge-intune-l1/README.md) | `JL.CISEDGEINT.L1` | CIS Microsoft Intune for Edge Benchmark v1.0.0, Level 1 |
| CIS Microsoft Intune for Office Benchmark | [cis-office-intune-l1](cis-office-intune-l1/README.md) | `JL.CISOFFINT.L1` | CIS Microsoft Intune for Office Benchmark v1.1.0, Level 1 |
| CIS Apple iOS 27 and iPadOS 27 Intune Benchmark | [cis-ios-intune-l1](cis-ios-intune-l1/README.md) | `JL.CISIOSINT.L1` | CIS Apple iOS 27 and iPadOS 27 Intune Benchmark v1.0.0, Level 1 |
| CIS Apple MacOS 27 Golden Gate Intune Benchmark  | [cis-macos-intune-l1](cis-macos-intune-l1/README.md) | `JL.CISMACINT.L1` | CIS Apple MacOS 27 Golden Gate Intune Benchmark v1.0.0, Level 1 |

### United States Department of Defense

| Pack | Folder | Code | Checks |
| --- | --- | --- | --- |
| DoD Windows 11 STIG | [dod-win11-intune](dod-win11-intune/README.md) | `JL.DODW11INT` | DoD Windows 11 STIG v2.11 |
| DoD Microsoft Defender Antivirus STIG | [dod-defender-intune](dod-defender-intune/README.md) | `JL.DODDEFINT` | DoD Microsoft Defender Antivirus STIG v2.10 |
| DoD Microsoft Edge STIG | [dod-edge-intune](dod-edge-intune/README.md) | `JL.DODEDGEINT` | DoD Microsoft Edge STIG v2.5 |
| DoD Microsoft Office 365 ProPlus STIG | [dod-m365-intune](dod-m365-intune/README.md) | `JL.DOD365INT` | DoD Microsoft Office 365 ProPlus STIG v3.8 |
| DoD Apple macOS 27 STIG | [dod-macos-intune](dod-macos-intune/README.md) | `JL.DODMACINT` | DoD Apple macOS 27 STIG v1.1 |

### Australia Blueprint for Secure Cloud

| Pack | Folder | Code | Checks |
| --- | --- | --- | --- |
| ASD Blueprint for Secure Cloud - Microsoft Edge Hardening | [asd-edge-intune](asd-edge-intune/README.md) | `JL.ASDEDGEINT` | ASD Blueprint for Secure Cloud - Microsoft Edge Hardening v1.4.0 |
| ASD Blueprint for Secure Cloud - Windows Hardening | [asd-win11-intune](asd-win11-intune/README.md) | `JL.ASDW11INT` | ASD Blueprint for Secure Cloud - Windows Hardening v1.3.6 |

### United Kingdom NCSC
| Pack | Folder | Code | Checks |
| --- | --- | --- | --- |
| NCSC Device Security Guidance - Windows | [ncsc-win11-intune](ncsc-win11-intune/README.md) | `JL.NCSCW11INT` | NCSC Device Security Guidance - Windows 11 v2.1 |

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/<folder>
    Connect-Maester
    Invoke-Maester -Pack <code>

Test IDs are `MP.<code>.<number>`, numbered in the order tests are added, such as `MP.JL.CISW11INT.L1.001`.
Each test's description names the CIS recommendation it checks.

## Repository layout

| Path | Contents |
| --- | --- |
| `<folder>/` | One pack: `maester-pack.json`, `maester-pack.guide.json`, `README.md`, `helpers/`, `tests/` |
| `<folder>/tests/` | `suite.json`, `frameworks/<key>.json` (requirement IDs and levels, no benchmark text), and one `Test.<ID>.ps1` + `Test.<ID>.md` per setting |
| `shared/helpers/` | The helper functions every pack uses. Change them here only; `tools/Sync-Helpers.ps1` copies them into each pack |
| `tests/shared/` | Pester tests of the shared helpers against faked Graph (`tests/<folder>/` for tests of one pack). Not installed with any pack |
| `.github/` | The CI workflow, issue templates (bug report, setting request) and the pull request checklist |
| `tools/` | `Test-Pack.ps1` (the checks CI runs) and `Sync-Helpers.ps1`, thin wrappers around [JLMaesterTools](https://github.com/Pacers31Colts18/maester-pack-tools-joeloveless), which they load from a clone next to this repository |

## Develop

Clone [maester-pack-tools-joeloveless](https://github.com/Pacers31Colts18/maester-pack-tools-joeloveless) next to this
repository; it has the functions that create packs and tests (`New-JLMaesterPack`, `New-JLMaesterTest`,
`Find-JLIntuneSetting`) and the checks the scripts below run.

```powershell
Install-PSResource Maester -Prerelease     # until Maester 3.0 is released
Import-Module ../maester-pack-tools-joeloveless/JLMaesterTools/JLMaesterTools.psd1
New-JLMaesterTest -Pack cis-win11-intune-l1 -Recommendation 1.2 ... -WhatIf   # draft a test; see Get-Help New-JLMaesterTest
./tools/Sync-Helpers.ps1                   # after changing shared/helpers
./tools/Test-Pack.ps1                      # pack checks
Invoke-Pester ./tests                      # helper tests
Connect-Maester; Invoke-MtTest -Path ./cis-win11-intune-l1   # against your tenant
```

## Releases

Each pack has its own `Version` in its `maester-pack.json`. A release is tagged `<folder>-v<version>`, such as
`cis-win11-intune-l1-v0.1.0`, with its notes under `## <folder> <version>` in [CHANGELOG.md](CHANGELOG.md). After a
push to `main` passes the checks, the workflow publishes every pack version that has no release yet (only when the
repository variable `PACK_RELEASES` is `true`). Keep each pack's `Guid` and `Code` for good.

## License

[MIT](LICENSE). The CIS Benchmarks are © Center for Internet Security and are not included here; the tests name the
recommendation numbers they check and describe them in their own words.
