---
name: create-intune-maester-test
description: Add or update a test in the Maester Packs in this repo (one pack per baseline profile; one test per setting for CIS, Microsoft, ASD and NCSC packs, one per STIG rule for the DoD STIG packs), such as a CIS Windows 11, macOS or iOS recommendation, a Defender, Edge or Office setting, a DoD STIG rule, or a new pack. Use when the user wants a test that checks an Intune setting (settings catalog, Endpoint Security, compliance or configuration profile property), wants existing tests reviewed or updated so stricter values pass, or wants a pack for another baseline or profile.
---

# Create an Intune Maester test or pack

Packs and tests are written by the `JLMaesterTools` module (repo `maester-pack-tools-joeloveless`, cloned next to this
one). Never write new test files, framework entries, README rows or CHANGELOG lines by hand: the module keeps them in
the repository's template and checks the result with Maester. Rule-only edits to existing tests (operator, expected
value, title and description) may be made directly in a bulk review when the module cannot apply them cleanly; keep
the generated structure and update every copy together. Load the module first:

```powershell
Import-Module ../maester-pack-tools-joeloveless/JLMaesterTools/JLMaesterTools.psd1 -Force
```

Each baseline profile is its own pack (a folder with `maester-pack.json`). Each setting is one native test (each
STIG rule, in the DoD STIG packs: see below): `<pack>/tests/Test.<ID>.ps1` and `Test.<ID>.md`. Reference:
`cis-win11-intune-l1/tests/Test.MP.JL.CISW11INT.L1.001.ps1`.

## Packs

| Pack folder | Code | Framework key |
| --- | --- | --- |
| `asd-win11-intune` | `JL.ASDW11INT` | `asd-win11int` |
| `cis-defender-intune-l1` | `JL.CISDEFINT.L1` | `cis-intune-defint-l1` |
| `cis-edge-intune-l1` | `JL.CISEDGEINT.L1` | `cis-intune-edge-l1` |
| `cis-ios-intune-l1` | `JL.CISIOSINT.L1` | `cis-intune-ios-l1` |
| `cis-macos-intune-l1` | `JL.CISMACINT.L1` | `cis-intune-macos-l1` |
| `cis-office-intune-l1` | `JL.CISOFFINT.L1` | `cis-intune-office-l1` |
| `cis-win11-intune-bl` | `JL.CISW11INT.BL` | `cis-intune-win11-bl` |
| `cis-win11-intune-l1` | `JL.CISW11INT.L1` | `cis-intune-win11-l1` |
| `dod-defender-intune` | `JL.DODDEFINT` | `dod-defint` |
| `dod-edge-intune` | `JL.DODEDGEINT` | `dod-edgeint` |
| `dod-m365-intune` | `JL.DOD365INT` | `dod-m365int` |
| `dod-macos-intune` | `JL.DODMACINT` | `dod-macos27-stig` |
| `dod-win11-intune` | `JL.DODW11INT` | `dod-win11-stig` |
| `msft-defender-intune` | `JL.MSFTDEFINT` | `msft-defint` |
| `msft-edge-intune` | `JL.MSFTEDGINT` | `msft-edgeint` |
| `msft-m365-intune` | `JL.MSFT365INT` | `msft-m365int` |
| `msft-win11-intune` | `JL.MSFTW11INT` | `msft-win11int` |
| `ncsc-win11-intune` | `JL.NCSCW11INT` | `ncsc-win11int` |

## DoD STIG packs

`dod-win11-intune`, `dod-macos-intune`, `dod-defender-intune`, `dod-edge-intune` and `dod-m365-intune` cover the DoD
STIGs, every CAT in one pack. They differ from the CIS packs:

- **One test per STIG rule**, not per setting: a STIG is scored per rule. When one Intune setting covers several rules
  (audit Success+Failure: Credential Validation is WN11-AU-000005 failures and WN11-AU-000010 successes), each rule
  gets its own test on the same setting with `-Operator in`: failures pass on Failure or Success+Failure, successes on
  Success or Success+Failure. Give each a distinct title and function name (`-Title` / `-FunctionName`, or
  `test.title` / `test.functionName` in a definition), or the module refuses the second as a duplicate function.
- **Recommendation is `Category.Number`** (see Recommendation numbers), not the STIG ID or Vuln ID. Tests already in
  the pack keep their STIG IDs.
- **Severity is the CAT**: CAT I = `High`, CAT II = `Medium`, CAT III = `Low`. No per-CAT packs; filter a run with
  `Invoke-Maester -Severity High`.
- Rule ids, CATs and pass values come from the user's STIG files (SCAP benchmark, manual STIG, DISA's Intune policy
  package). The SCAP benchmark omits manual-check rules; don't number a setting it lacks without the manual STIG.
- Rules with no Intune setting (DISA's "not native to Intune" list, device state) are skipped tests (`-SkipReason`),
  as in the CIS packs, not Investigate.

Test ID: `MP.<Code>.<number>`, e.g. `MP.JL.CISW11INT.L1.016`. The module numbers tests in the order they are added
(the pack's next free number; a definition run numbers its entries in file order), so never pick an ID. The recommendation number
stays with the test: it is the `Control` (`<framework key>:<recommendation>`, the framework requirement) and is named
in the `.md`'s Description section.

## Recommendation numbers

For every baseline, CIS and STIG included, the recommendation number (`ref` in a definition, `-Recommendation`) is
`Category.Number`: the last level of the setting's category path without spaces or a trailing "settings", then a count
within that category, such as `Firewall.3` or `SmartScreen.1`. Don't use the benchmark's own numbers or STIG IDs.
`Export-JLMaesterTestDefinition` fills these in. Tests that already exist keep their numbers.

## Stricter values pass

Every test accepts a value stricter than the baseline's, not only the baseline's own: `Block` where the benchmark
says `Audit` (ask about `Warn`, which warns but lets the user proceed), a higher encryption strength or protection
level, a shorter update interval, a longer cloud timeout. In a definition use `onlyFrom` (or `atLeast` / `atMost` for
numbers) with every accepted value, and `includes` for a list the policy may add to; with `New-JLMaesterTest` use
`-Operator`. Confirm each option id in the settings catalog (see Rules for sources). Watch for values that are numbers
but not stricter, such as a signature update interval, passcode age or sleep timer of 0: `0` means never or disabled,
so do not use `le` for those settings. Use an `in` list or a `match` regex such as `^(?:[1-9]|10)$` that excludes 0,
and say "or fewer, but not 0" in the title and description. Name the accepted values in `valueName`. If which value is
stricter is debatable, ask.

## Adding a test

1. **Work out the request**: which pack (profile), which recommendation, which setting.
2. **Collect only what is missing**, in one message: recommendation number, severity and level (from the user's
   benchmark), the required value, and either a policy that already has the setting (best: ids come from the tenant)
   or the ids themselves. Ask whether the user wants a description: their words, a draft in your own words for them
   to edit, or none (leave out `-Description`). The `.md` opens with a `#### Description` section: the description,
   then `<benchmark>, recommendation <n> (Level <n>).` and what passes. Never paste benchmark text. Don't ask for **Area**: it defaults to the
   setting's own Intune category, the last level of its path (`Sleep Settings` for Administrative Templates > System >
   Power Management > Sleep Settings; the `.md` names the whole path), and the report filters on it. Pass `-Area` only when the user wants another section, or when there is no category
   path to take it from (compliance and deviceConfiguration sources) or it is longer than 60 characters. Product
   comes from the pack's framework file. Feature is the Intune feature, as Maester's own Intune tests name it:
   `Device configuration` for settings catalog and configuration profiles (`Endpoint security` when `-FromPolicy` reads
   an Endpoint security policy), `Device compliance` for compliance, `Tenant administration` for tenant settings. Pass
   `-Product` or `-Feature` only to override them.
3. **Look the setting up** when Graph is connected: `Find-JLIntuneSetting -PolicyName '<policy or wildcard>' -Name '<setting*>'`
   shows the setting definition id, the value the policy sets, and every option with its label.
4. **Draft with -WhatIf and show the user both files** before writing:
   ```powershell
   $draft = New-JLMaesterTest -Pack <folder> -Recommendation <n> -Severity <s> -FromPolicy '<policy>' `
       -SettingDisplayName '<setting>' -ValueDisplayName '<label>' -Description '<own words>' -WhatIf
   $draft.Ps1; $draft.Markdown
   ```
   Without a tenant, pass `-SettingDefinitionId`, `-Expected`, `-Platform`, `-SettingDisplayName`, `-ValueDisplayName`
   and `-CategoryPath` instead of `-FromPolicy`. Compliance / configuration profile settings: `-Source compliance`
   (or `deviceConfiguration`) with `-ODataType` and `-Property`. Wait for approval.
5. **Write**: the same command without `-WhatIf`. It writes both files, the framework requirement, the README row and
   the CHANGELOG line, bumps the pack version when its current version is released (git tag `<folder>-v<version>`),
   and undoes everything if Get-MtTest or Test-MtPack rejects the result.
6. **Check**: `./tools/Test-Pack.ps1 -Pack <folder>` must pass. If Graph is connected, run
   `Invoke-MtTest -Path ./<folder> -Id <ID>` and report the real result and its table. If not connected, say so and
   give the user that command. Never report a test as working without a run.

## Adding several tests

Use a definition: one JSON file per pack, `definitions/<pack>.json`, holding one entry per test. The format (targets,
rule ops, the `test` block) is under "Definitions" in the tools repo's `README.md`; read it before editing a file.

1. **Export** it from the tenant's policies (needs `Connect-Maester`):
   `Export-JLMaesterTestDefinition -PolicyName '<policies>' -Pack <folder> -BaselineId <id>`. What the pack already tests
   is left out, and an existing file is only replaced with `-Force`, which loses every edit made to it.
2. **Edit** it with the user: fill in `test.severity` (or pass `-Severity` as the default for every entry), delete the
   entries they don't want, and check each `rule` against "Stricter values pass" and the benchmark's wording. Lists come
   out as `onlyFrom`; use `includes` where the benchmark says "includes".
3. **Draft**: `New-JLMaesterTest -Path .\definitions\<pack>.json -WhatIf`. Show the user the `Recommendation`, `Id`, `Title`,
   `Area` and `Children` of every draft. It is all or nothing, so a failing entry means fix the file and run it again.
4. **Write**: the same command without `-WhatIf`.

**Children:** the export writes a setting's entry alone, then one entry per child (the setting and that child, with
`test.namedByChild`), so each test fails for one setting. Keep that split. When the benchmark numbers several children
as one recommendation, move them into one entry's `children` and remove `test.namedByChild`.

**The same setting in several places** (macOS Energy Saver under Desktop Power, Laptop Battery Power and Laptop Power):
give the entries the same `ref`, and they become one test that passes only when each setting does. Identify settings by
id, not by name: CIS and Intune names differ.

**Profiles and compliance policies:** `test.name` is the Graph property, to replace with the benchmark's name, and the
section goes after the kind of policy in `test.categoryPath`, as it becomes the Area. The tenant's Compliance policy
settings are not exported: add an entry with a `tenantSetting` target and `property` `secureByDefault` or
`deviceComplianceCheckinThresholdDays`.

## Matching the benchmark's wording

Read the recommendation's title and remediation, not only its value: "or greater", "or fewer", "or higher", "include",
"NOT set to", "any value other than" and "is configured" are not `eq`. Use `-Operator` (`ge`, `le`, `in`, `contains`,
`ne`, `exists`, `match` for a range like "1 to 900, but not 0") and, for a child value, `-ChildOperator`. To fix a test
that already exists, pass `-Replace`: it keeps the test's ID.

## Reviewing or updating existing tests

When asked to review existing tests, for example whether stricter values pass:

1. Read each test's operator, expected value, `.md` wording and framework/definition entry.
2. Compare against the benchmark wording and the setting's allowed options. Do not assume `eq` is right for numeric or
   ordered settings.
3. Apply "Stricter values pass", including the 0-means-never exception, and ask about debatable cases.
4. Update the test `.ps1`, `.md`, README table row and matching `definitions/<pack>.json` entry together. Do not leave
   an old title or wording in only one of them.
5. Run `./tools/Test-Pack.ps1 -Pack <folder>` and `Invoke-Pester ./tests`; if Graph is connected, run the changed tests.
6. Use `New-JLMaesterTest -Replace` where it can make the change. Rule-only bulk edits may be made directly in the
   generated files when it cannot; keep the template and rerun both checks.

## Adding a pack

A new profile (e.g. L2) or baseline is a new pack. Confirm the Code with the user first; it can never change.

```powershell
New-JLMaesterPack -Folder <folder> -Code <Code> -FrameworkKey <key> `
    -BenchmarkName '<benchmark>' -BenchmarkVersion <x.y.z> -BenchmarkUrl <url> -Level <L2> -Tags CIS-Intune, <L2> -WhatIf
```

The pack's display name is the benchmark name. Then without `-WhatIf`. Then add its row to the Packs table above. Codes are up to three dot-separated parts of 2-10
letters or digits, no hyphens, and must not overlap another pack's. Tags `CIS`, `MT`, `Maester`, `Custom`, `All` and
the other built-in suite names are refused.

## Template rules the module follows

- Title `<setting as Intune shows it> is set to <value>`, plain text. Function `Test-JL<setting definition id>`
  without the `device_vendor_msft_policy_config_` prefix (the picked child's id when one is picked; policy type and
  property for compliance), such as `Test-JLAbovelockAllowtoasts`: unique within the pack, as Maester requires. The same name in two installed packs is fine; two pack folders run together by path fail with `DuplicateId`.
- What the test checks is in `param()` with the recommendation's values as defaults; the operator is a literal in the
  body (`-Operator eq` by default).
- Attribute `Product`: the same for every test of a pack, from its framework file; it is the report's Category, so
  tests of all Intune packs group together. `Feature`: the Intune feature (`Device configuration`, `Endpoint security`,
  `Device compliance`, `Tenant administration`), as on Maester's Intune page. A benchmark is picked by its `Control`
  prefix or the pack's tags, not by Feature. `Area`: the setting's own Intune category
  (last level of the path) by default, `-Area` to override it.

## Benchmark name and version

The framework file `tests/frameworks/<key>.json` holds the source of truth for `Name` and `Version`. The name is
repeated in the manifest, guide, pack README, repo README, every test `.md` Description line (without the level suffix)
and `definitions/<pack>.json` (`baseline.name`); the version is repeated in the manifest `Description`, guide `Summary`,
pack README and repo README. `Test-Pack.ps1` fails when those files do not say `v<Version>`, but it does not check the
name in test `.md` files or definitions. After changing a benchmark name or version, search the pack and definitions
for the old name and update every copy. To move to a new benchmark version, follow "Moving to a new benchmark version"
in the pack README.

## Helpers

`shared/helpers/` is the only place to change helper code, one function per file named after the function; then run
`./tools/Sync-Helpers.ps1` and `Invoke-Pester ./tests`. Never edit `<pack>/helpers/`.

- `Test-JlIntuneSetting`: passes when at least one assigned policy sets the setting as expected and no assigned policy
  conflicts. `-IncludeUnassigned` and `-AllowConflicts` relax that. `-ChildSettingDefinitionId` / `-ChildExpected`
  (pairs; `-ChildOperator`, eq by default) add child settings that must match in the same policy, such as the option under an Administrative
  Templates setting's Enabled. `New-JLMaesterTest -FromPolicy` adds the children the policy configures (title
  `<setting> is set to Enabled: <child value>`); show them to the user in the draft, `-NoChildren` leaves them out.
  `-ChildOperator` (one per child, eq by default) compares a child with ge, in (values separated by `|`), exists, ... When the benchmark numbers a parent's
  children separately (`<setting>: <child>`), one test per child: the parent's id in `-SettingDefinitionId`, the
  child's in `-ChildSettingDefinitionId` (title `<setting>: <child> is set to Enabled: <child value>`).
- A compliance or configuration profile property set to `false` is Not configured (Intune doesn't apply it), so the
  helper leaves that policy out: a Defender-only compliance policy with `bitLockerEnabled: false` doesn't fail the
  BitLocker test.

## Rules

- **Never invent ids.** Every setting definition id, option id, property name, group id, recommendation number and
  level must come from the user, the tenant (Graph), a file the user points at, or the Intune settings catalog for
  setting and option ids. If it can't be verified, ask.
- **Framework sources are user-supplied.** Benchmark wording, recommendations and values come from the user's own
  benchmark files, not third-party aggregators or MCP servers. Use `Find-JLIntuneSetting` or the Intune settings
  catalog viewer MCP to confirm setting and option ids, not to source benchmark content.

## What the tests can't check

- Whether devices applied the setting: the tests read tenant configuration, not device state.
- Legacy Endpoint Security intents, Administrative Templates profiles (`groupPolicyConfigurations`),
  settings-catalog-style compliance policies (`deviceManagement/compliancePolicies`), app protection and enrollment
  policies. If a request needs an unsupported source, say so rather than approximating it.
- Settings with no Intune policy setting, such as services set by a script: write an always-skipped test with
  `-SkipReason '<why>'`, `-SettingDisplayName`, `-ValueDisplayName` and `-Area` (no setting ids), so the report still
  lists the recommendation.
