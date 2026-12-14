# DoD Microsoft Edge STIG

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [DoD Microsoft Edge STIG](https://ncp.nist.gov/checklist/986) v2.5. One test per setting; tests are numbered in the order they were added (MP.JL.DODEDGEINT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/dod-edge-intune
    Connect-Maester
    Invoke-Maester -Pack JL.DODEDGEINT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./dod-edge-intune | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/dod-edgeint.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## dod-edge-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.DODEDGEINT.001 | MicrosoftEdge.1 | Update policy override is set to Enabled | Medium |
| MP.JL.DODEDGEINT.002 | MicrosoftEdge.2 | Update policy override: Policy (Device) is set to Enabled: Always allow updates (recommended) | Medium |
| MP.JL.DODEDGEINT.003 | MicrosoftEdge.3 | Allow download restrictions is set to Enabled | Medium |
| MP.JL.DODEDGEINT.004 | MicrosoftEdge.4 | Allow download restrictions: Download restrictions (Device) is set to Enabled: Block malicious downloads and dangerous file types, Block potentially dangerous or unwanted downloads and dangerous file types, or Block all downloads | Medium |
| MP.JL.DODEDGEINT.005 | MicrosoftEdge.5 | Allow importing of autofill form data is set to Disabled | Medium |
| MP.JL.DODEDGEINT.006 | MicrosoftEdge.6 | Allow importing of browser settings is set to Disabled | Medium |
| MP.JL.DODEDGEINT.007 | MicrosoftEdge.7 | Allow importing of browsing history is set to Disabled | Medium |
| MP.JL.DODEDGEINT.008 | MicrosoftEdge.8 | Allow importing of Cookies is set to Disabled | Medium |
| MP.JL.DODEDGEINT.009 | MicrosoftEdge.9 | Allow importing of extensions is set to Disabled | Medium |
| MP.JL.DODEDGEINT.010 | MicrosoftEdge.10 | Allow importing of home page settings is set to Disabled | Medium |
| MP.JL.DODEDGEINT.011 | MicrosoftEdge.11 | Allow importing of open tabs is set to Disabled | Medium |
| MP.JL.DODEDGEINT.012 | MicrosoftEdge.12 | Allow importing of payment info is set to Disabled | Medium |
| MP.JL.DODEDGEINT.013 | MicrosoftEdge.13 | Allow importing of saved passwords is set to Disabled | Medium |
| MP.JL.DODEDGEINT.014 | MicrosoftEdge.14 | Allow importing of search engine settings is set to Disabled | Medium |
| MP.JL.DODEDGEINT.015 | MicrosoftEdge.15 | Allow importing of shortcuts is set to Disabled | Medium |
| MP.JL.DODEDGEINT.016 | MicrosoftEdge.16 | Allow media autoplay for websites is set to Disabled | Medium |
| MP.JL.DODEDGEINT.017 | MicrosoftEdge.17 | Allow media autoplay on specific sites is set to Enabled | Medium |
| MP.JL.DODEDGEINT.018 | MicrosoftEdge.18 | Allow media autoplay on specific sites: Allow media autoplay on specific sites (Device) is set to Enabled: [*.]gov, [*.]mil | Medium |
| MP.JL.DODEDGEINT.019 | MicrosoftEdge.19 | Allow personalization of ads, search and news by sending browsing history to Microsoft is set to Disabled | Medium |
| MP.JL.DODEDGEINT.020 | MicrosoftEdge.20 | Allow QUIC protocol is set to Disabled | Medium |
| MP.JL.DODEDGEINT.021 | MicrosoftEdge.21 | Allow user feedback is set to Disabled | Medium |
| MP.JL.DODEDGEINT.022 | MicrosoftEdge.22 | Allow websites to query for available payment methods is set to Disabled | Medium |
| MP.JL.DODEDGEINT.023 | MicrosoftEdge.23 | Ask where to save downloaded files is set to Enabled | Medium |
| MP.JL.DODEDGEINT.024 | MicrosoftEdge.24 | Block tracking of users' web-browsing activity is set to Enabled | Medium |
| MP.JL.DODEDGEINT.025 | MicrosoftEdge.25 | Block tracking of users' web-browsing activity: Block tracking of users' web-browsing activity (Device) is set to Enabled: Balanced or Strict | Medium |
| MP.JL.DODEDGEINT.026 | Cast.1 | Enable Google Cast is set to Disabled | Medium |
| MP.JL.DODEDGEINT.027 | MicrosoftEdge.26 | Compose is enabled for writing on the web is set to Disabled | Medium |
| MP.JL.DODEDGEINT.028 | MicrosoftEdge.27 | Configure InPrivate mode availability is set to Enabled | Medium |
| MP.JL.DODEDGEINT.029 | MicrosoftEdge.28 | Configure InPrivate mode availability: Configure InPrivate mode availability (Device) is set to Enabled: InPrivate mode disabled | Medium |
| MP.JL.DODEDGEINT.030 | MicrosoftEdge.29 | Configure the default paste format of URLs copied from Microsoft Edge, and determine if additional formats will be available to users is set to Enabled | Medium |
| MP.JL.DODEDGEINT.031 | MicrosoftEdge.30 | Configure the default paste format of URLs copied from Microsoft Edge, and determine if additional formats will be available to users: Configure the default paste format of URLs copied from Microsoft Edge, and determine if additional formats will be available to users (Device) is set to Enabled: The plain URL without any extra information, such as the page's title. This is the recommended option when this policy is configured. For more information, see the description. | Medium |
| MP.JL.DODEDGEINT.032 | MicrosoftEdge.31 | Configure the Share experience is set to Enabled | Medium |
| MP.JL.DODEDGEINT.033 | MicrosoftEdge.32 | Configure the Share experience: Configure the Share experience (Device) is set to Enabled: Don't allow using the Share experience | Medium |
| MP.JL.DODEDGEINT.034 | Content.1 | Allow pop-up windows on specific sites is set to Enabled | Medium |
| MP.JL.DODEDGEINT.035 | Content.2 | Allow pop-up windows on specific sites: Allow pop-up windows on specific sites (Device) is set to Enabled: [*.]mil, [*.]gov | Medium |
| MP.JL.DODEDGEINT.036 | Content.3 | Configure cookies is set to Enabled | Medium |
| MP.JL.DODEDGEINT.037 | Content.4 | Configure cookies: Configure cookies (Device) is set to Enabled: Keep cookies for the duration of the session | Medium |
| MP.JL.DODEDGEINT.038 | Content.5 | Control use of the Web Bluetooth API is set to Enabled | Medium |
| MP.JL.DODEDGEINT.039 | Content.6 | Control use of the Web Bluetooth API: Control use of the Web Bluetooth API (Device) is set to Enabled: Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API | Medium |
| MP.JL.DODEDGEINT.040 | Content.7 | Control use of the WebUSB API is set to Enabled | Medium |
| MP.JL.DODEDGEINT.041 | Content.8 | Control use of the WebUSB API: Control use of the WebUSB API (Device) is set to Enabled: Do not allow any site to request access to USB devices via the WebUSB API | Medium |
| MP.JL.DODEDGEINT.042 | Content.9 | Default geolocation setting is set to Enabled | Medium |
| MP.JL.DODEDGEINT.043 | Content.10 | Default geolocation setting: Default geolocation setting (Device) is set to Enabled: Don't allow any site to track users' physical location | Medium |
| MP.JL.DODEDGEINT.044 | Content.11 | Default pop-up window setting is set to Enabled | Medium |
| MP.JL.DODEDGEINT.045 | Content.12 | Default pop-up window setting: Default pop-up window setting (Device) is set to Enabled: Do not allow any site to show popups | Medium |
| MP.JL.DODEDGEINT.046 | MicrosoftEdge.33 | Continue running background apps after Microsoft Edge closes is set to Disabled | Medium |
| MP.JL.DODEDGEINT.047 | MicrosoftEdge.34 | Control where developer tools can be used is set to Enabled | Medium |
| MP.JL.DODEDGEINT.048 | MicrosoftEdge.35 | Control where developer tools can be used: Control where developer tools can be used (Device) is set to Enabled: Don't allow using the developer tools | Medium |
| MP.JL.DODEDGEINT.049 | MicrosoftEdge.36 | Disable synchronization of data using Microsoft sync services is set to Enabled | Medium |
| MP.JL.DODEDGEINT.050 | MicrosoftEdge.37 | Enable AutoFill for addresses is set to Disabled | Medium |
| MP.JL.DODEDGEINT.051 | MicrosoftEdge.38 | Enable AutoFill for payment instruments is set to Disabled | Medium |
| MP.JL.DODEDGEINT.052 | MicrosoftEdge.39 | Enable deleting browser and download history is set to Disabled | Medium |
| MP.JL.DODEDGEINT.053 | MicrosoftEdge.40 | Enable guest mode is set to Disabled | Medium |
| MP.JL.DODEDGEINT.054 | MicrosoftEdge.41 | Enable network prediction is set to Enabled | Medium |
| MP.JL.DODEDGEINT.055 | MicrosoftEdge.42 | Enable network prediction: Enable network prediction (Device) is set to Enabled: Don't predict network actions on any network connection | Medium |
| MP.JL.DODEDGEINT.056 | MicrosoftEdge.43 | Enable online OCSP/CRL checks is set to Enabled | Medium |
| MP.JL.DODEDGEINT.057 | MicrosoftEdge.44 | Enable search suggestions is set to Disabled | Medium |
| MP.JL.DODEDGEINT.058 | MicrosoftEdge.45 | Enable site isolation for every site is set to Enabled | Medium |
| MP.JL.DODEDGEINT.059 | MicrosoftEdge.46 | Enable site isolation for specific origins is set to Enabled | Medium |
| MP.JL.DODEDGEINT.060 | MicrosoftEdge.47 | Enable site isolation for specific origins: Enable site isolation for specific origins (Device) is set to Enabled: any value | Medium |
| MP.JL.DODEDGEINT.061 | MicrosoftEdge.48 | Enable the Collections feature is set to Disabled | Medium |
| MP.JL.DODEDGEINT.062 | Extensions.1 | Control which extensions cannot be installed is set to Enabled | Medium |
| MP.JL.DODEDGEINT.063 | Extensions.2 | Control which extensions cannot be installed: Extension IDs the user should be prevented from installing (or * for all) (Device) is set to Enabled: * | Medium |
| MP.JL.DODEDGEINT.064 | HTTPAuthentication.1 | Supported authentication schemes is set to Enabled | Medium |
| MP.JL.DODEDGEINT.065 | HTTPAuthentication.2 | Supported authentication schemes: Supported authentication schemes (Device) is set to Enabled: ntlm,negotiate | Medium |
| MP.JL.DODEDGEINT.066 | MicrosoftEdge.49 | Manage Search Engines is set to Enabled | Medium |
| MP.JL.DODEDGEINT.067 | MicrosoftEdge.50 | Manage Search Engines: Manage Search Engines (Device) is set to Enabled: [{"allow_search_engine_discovery": false},{"is_default": true,"name": "Microsoft Bing","keyword": "bing","search_url": "https://www.bing.com/search?q={searchTerms}"},{"name": "Google","keyword": "google","search_url": "https://www.google.com/search?q={searchTerms}"}] | Medium |
| MP.JL.DODEDGEINT.068 | MicrosoftEdge.51 | Notify a user that a browser restart is recommended or required for pending updates is set to Enabled | Medium |
| MP.JL.DODEDGEINT.069 | MicrosoftEdge.52 | Notify a user that a browser restart is recommended or required for pending updates: Notify a user that a browser restart is recommended or required for pending updates (Device) is set to Enabled: Required - Show a recurring prompt to the user indicating that a restart is required | Medium |
| MP.JL.DODEDGEINT.070 | PasswordManagerAndProtection.1 | Enable saving passwords to the password manager is set to Disabled | Medium |
| MP.JL.DODEDGEINT.071 | ProxyServer.1 | Proxy settings is set to Enabled | Medium |
| MP.JL.DODEDGEINT.072 | ProxyServer.2 | Proxy settings: Proxy settings (Device) is set to Enabled: any value | Medium |
| MP.JL.DODEDGEINT.073 | MicrosoftEdge.53 | Show Hubs Sidebar is set to Disabled | Medium |
| MP.JL.DODEDGEINT.074 | SmartScreen.1 | Configure Microsoft Defender SmartScreen is set to Enabled | Medium |
| MP.JL.DODEDGEINT.075 | SmartScreen.2 | Configure Microsoft Defender SmartScreen to block potentially unwanted apps is set to Enabled | Medium |
| MP.JL.DODEDGEINT.076 | SmartScreen.3 | Prevent bypassing Microsoft Defender SmartScreen prompts for sites is set to Enabled | Medium |
| MP.JL.DODEDGEINT.077 | SmartScreen.4 | Prevent bypassing of Microsoft Defender SmartScreen warnings about downloads is set to Enabled | Medium |
| MP.JL.DODEDGEINT.078 | MicrosoftEdge.54 | Spell checking provided by Microsoft Editor is set to Disabled | Medium |
| MP.JL.DODEDGEINT.079 | MicrosoftEdge.55 | Suggest similar pages when a webpage can’t be found is set to Disabled | Medium |
| MP.JL.DODEDGEINT.080 | MicrosoftEdge.56 | Use built-in DNS client is set to Disabled | Medium |
| MP.JL.DODEDGEINT.081 | MicrosoftEdge.57 | Visual search enabled is set to Disabled | Medium |
