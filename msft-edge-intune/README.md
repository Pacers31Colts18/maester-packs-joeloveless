# Microsoft Security Baseline for Microsoft Edge - v139

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [Microsoft Security Baseline for Microsoft Edge - v139](https://learn.microsoft.com/en-us/intune/device-security/security-baselines/ref-v2-edge-settings?pivots=edge-v139) v139. One test per setting; tests are numbered in the order they were added (MP.JL.MSFTEDGINT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/msft-edge-intune
    Connect-Maester
    Invoke-Maester -Pack JL.MSFTEDGINT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./msft-edge-intune | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/msft-edgeint.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## msft-edge-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.MSFTEDGINT.001 | TypoProtection.1 | Configure Edge Website Typo Protection is set to Enabled | Medium |
| MP.JL.MSFTEDGINT.002 | Extensions.1 | Control which extensions cannot be installed is set to Enabled: * | Medium |
| MP.JL.MSFTEDGINT.003 | HTTPAuthentication.1 | Allow Basic authentication for HTTP is set to Disabled | Medium |
| MP.JL.MSFTEDGINT.004 | HTTPAuthentication.2 | Supported authentication schemes is set to Enabled: ntlm,negotiate | Medium |
| MP.JL.MSFTEDGINT.005 | NativeMessaging.1 | Allow user-level native messaging hosts (installed without admin permissions) is set to Disabled | Medium |
| MP.JL.MSFTEDGINT.006 | SmartScreen.1 | Configure Microsoft Defender SmartScreen is set to Enabled | Medium |
| MP.JL.MSFTEDGINT.007 | SmartScreen.2 | Configure Microsoft Defender SmartScreen to block potentially unwanted apps is set to Enabled | Medium |
| MP.JL.MSFTEDGINT.008 | SmartScreen.3 | Prevent bypassing Microsoft Defender SmartScreen prompts for sites is set to Enabled | Medium |
| MP.JL.MSFTEDGINT.009 | SmartScreen.4 | Prevent bypassing of Microsoft Defender SmartScreen warnings about downloads is set to Enabled | Medium |
| MP.JL.MSFTEDGINT.010 | MicrosoftEdge.1 | Allow unconfigured sites to be reloaded in Internet Explorer mode is set to Disabled | Medium |
| MP.JL.MSFTEDGINT.011 | MicrosoftEdge.2 | Allow users to proceed from the HTTPS warning page is set to Disabled | Medium |
| MP.JL.MSFTEDGINT.012 | MicrosoftEdge.3 | Automatically open downloaded MHT or MHTML files from the web in Internet Explorer mode is set to Disabled | Medium |
| MP.JL.MSFTEDGINT.013 | MicrosoftEdge.4 | Dynamic Code Settings is set to Enabled: Prevent the browser process from creating dynamic code | Medium |
| MP.JL.MSFTEDGINT.014 | MicrosoftEdge.5 | Enable Application Bound Encryption is set to Enabled | Medium |
| MP.JL.MSFTEDGINT.015 | MicrosoftEdge.6 | Enable browser legacy extension point blocking is set to Enabled | Medium |
| MP.JL.MSFTEDGINT.016 | MicrosoftEdge.7 | Enable site isolation for every site is set to Enabled | Medium |
| MP.JL.MSFTEDGINT.017 | MicrosoftEdge.8 | Show the Reload in Internet Explorer mode button in the toolbar is set to Disabled | Medium |
| MP.JL.MSFTEDGINT.018 | MicrosoftEdge.9 | Specifies whether SharedArrayBuffers can be used in a non cross-origin-isolated context is set to Disabled | Medium |
| MP.JL.MSFTEDGINT.019 | MicrosoftEdge.10 | Allow software WebGL fallback using SwiftShader is set to Disabled | Medium |
