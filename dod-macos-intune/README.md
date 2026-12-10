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
