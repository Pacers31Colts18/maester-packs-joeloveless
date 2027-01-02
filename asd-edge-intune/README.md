# ASD Blueprint for Secure Cloud - Microsoft Edge Hardening

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [ASD Blueprint for Secure Cloud - Microsoft Edge Hardening](https://blueprint.asd.gov.au/configuration/intune/devices/configuration-policies/asd-edge-hardening/) v1.4.0. One test per setting; tests are numbered in the order they were added (MP.JL.ASDEDGEINT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/asd-edge-intune
    Connect-Maester
    Invoke-Maester -Pack JL.ASDEDGEINT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./asd-edge-intune | Select-Object -ExpandProperty Parameters` lists them):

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

The benchmark's name and version are set in one place: `tests/frameworks/asd-edgeint.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## asd-edge-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.ASDEDGEINT.001 | MicrosoftEdge.1 | Ads setting for sites with intrusive ads is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.002 | MicrosoftEdge.2 | Ads setting for sites with intrusive ads: Ads setting for sites with intrusive ads (Device) is set to Enabled: Block ads on sites with intrusive ads. (Default value) | Medium |
| MP.JL.ASDEDGEINT.003 | MicrosoftEdge.3 | Allow download restrictions is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.004 | MicrosoftEdge.4 | Allow download restrictions: Download restrictions (Device) is set to Enabled: Block potentially dangerous or unwanted downloads and dangerous file types, or Block all downloads | Medium |
| MP.JL.ASDEDGEINT.005 | MicrosoftEdge.5 | Allow feature recommendations and browser assistance notifications from Microsoft Edge is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.006 | MicrosoftEdge.6 | Allow features to download assets from the Asset Delivery Service is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.007 | MicrosoftEdge.7 | Allow import of data from other browsers on each Microsoft Edge launch is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.008 | MicrosoftEdge.8 | Allow importing of autofill form data is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.009 | MicrosoftEdge.9 | Allow importing of Cookies is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.010 | MicrosoftEdge.10 | Allow importing of extensions is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.011 | MicrosoftEdge.11 | Allow importing of payment info is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.012 | MicrosoftEdge.12 | Allow importing of saved passwords is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.013 | MicrosoftEdge.13 | Allow pages to use the built-in AI APIs. is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.014 | MicrosoftEdge.14 | Allow personalization of ads, search and news by sending browsing history to Microsoft is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.015 | MicrosoftEdge.15 | Allow remote debugging is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.016 | MicrosoftEdge.16 | Allow specific apps to be opened in Microsoft Edge sidebar is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.017 | MicrosoftEdge.17 | Allow specific apps to be opened in Microsoft Edge sidebar: Allow specific apps to be opened in Microsoft Edge sidebar (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.018 | MicrosoftEdge.18 | Allow suggestions from local providers is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.019 | MicrosoftEdge.19 | Allow user feedback is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.020 | MicrosoftEdge.20 | Allow users to bypass Enhanced Security Mode is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.021 | MicrosoftEdge.21 | Allow websites to query for available payment methods is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.022 | MicrosoftEdge.22 | Automatically import another browser's data and settings at first run is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.023 | MicrosoftEdge.23 | Automatically import another browser's data and settings at first run: Automatically import another browser's data and settings at first run (Device) is set to Enabled: Disables automatic import, and the import section of the first-run experience is skipped | Medium |
| MP.JL.ASDEDGEINT.024 | MicrosoftEdge.24 | Automatically open Copilot side pane with contextual insights for links opened from Outlook is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.025 | MicrosoftEdge.25 | Block access to a list of URLs is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.026 | MicrosoftEdge.26 | Block access to a list of URLs: Block access to a list of URLs (Device) is set to Enabled: edge://inspect, edge://net-export, edge://tracing | Medium |
| MP.JL.ASDEDGEINT.027 | MicrosoftEdge.27 | Block third party cookies is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.028 | MicrosoftEdge.28 | Block tracking of users' web-browsing activity is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.029 | MicrosoftEdge.29 | Block tracking of users' web-browsing activity: Block tracking of users' web-browsing activity (Device) is set to Enabled: Balanced or Strict | Medium |
| MP.JL.ASDEDGEINT.030 | MicrosoftEdge.30 | Browser sign-in settings is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.031 | MicrosoftEdge.31 | Browser sign-in settings: Browser sign-in settings (Device) is set to Enabled: Enable browser sign-in or Force users to sign-in to use the browser | Medium |
| MP.JL.ASDEDGEINT.032 | MicrosoftEdge.32 | Browsing Data Lifetime Settings is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.033 | MicrosoftEdge.33 | Browsing Data Lifetime Settings: Browsing Data Lifetime Settings (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.034 | Cast.1 | Enable Google Cast is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.035 | MicrosoftEdge.34 | Clear cached images and files when Microsoft Edge closes is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.036 | MicrosoftEdge.35 | Compose is enabled for writing on the web is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.037 | MicrosoftEdge.36 | Configure Do Not Track is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.038 | MicrosoftEdge.37 | Configure if the ads transparency feature is enabled is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.039 | MicrosoftEdge.38 | Configure Internet Explorer integration is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.040 | MicrosoftEdge.39 | Configure Internet Explorer integration: Configure Internet Explorer integration (Device) is set to Enabled: Internet Explorer mode | Medium |
| MP.JL.ASDEDGEINT.041 | MicrosoftEdge.40 | Configure the Enterprise Mode Cloud Site List is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.042 | MicrosoftEdge.41 | Configure the Enterprise Mode Cloud Site List: Configure the Enterprise Mode Cloud Site List (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.043 | MicrosoftEdge.42 | Configure the list of domains for which enhance security mode will always be enforced is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.044 | MicrosoftEdge.43 | Configure the list of domains for which enhance security mode will always be enforced: Configure the list of domains for which enhance security mode will always be enforced (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.045 | MicrosoftEdge.44 | Configure the list of domains for which enhance security mode will not be enforced is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.046 | MicrosoftEdge.45 | Configure the list of domains for which enhance security mode will not be enforced: Configure the list of domains for which enhance security mode will not be enforced (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.047 | MicrosoftEdge.46 | Configure the list of types that are excluded from synchronization is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.048 | MicrosoftEdge.47 | Configure the list of types that are excluded from synchronization: Configure the list of types that are excluded from synchronization (Device) is set to Enabled: passwords, autofill, payments, history, openTabs, extensions | Medium |
| MP.JL.ASDEDGEINT.049 | MicrosoftEdge.48 | Configure whether a user always has a default profile automatically signed in with their work or school account is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.050 | Content.1 | Choose whether users can receive customized background images and text, suggestions, notifications, and tips for Microsoft services is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.051 | Content.2 | Control use of insecure content exceptions is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.052 | Content.3 | Control use of insecure content exceptions: Control use of insecure content exceptions (Device) is set to Enabled: Do not allow any site to load blockable mixed content | Medium |
| MP.JL.ASDEDGEINT.053 | MicrosoftEdge.49 | Continue running background apps after Microsoft Edge closes is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.054 | MicrosoftEdge.50 | Control access to AI-enhanced search in History is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.055 | MicrosoftEdge.51 | Control communication with the Experimentation and Configuration Service is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.056 | MicrosoftEdge.52 | Control communication with the Experimentation and Configuration Service: Control communication with the Experimentation and Configuration Service (Device) is set to Enabled: Disable communication with the Experimentation and Configuration Service | Medium |
| MP.JL.ASDEDGEINT.057 | MicrosoftEdge.53 | Control Copilot access to Microsoft Edge page content for Entra account user profiles when using Copilot in the Microsoft Edge sidepane is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.058 | MicrosoftEdge.54 | Control Copilot access to page context for Microsoft Entra ID profiles is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.059 | MicrosoftEdge.55 | Control the mode of DNS-over-HTTPS is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.060 | MicrosoftEdge.56 | Control the mode of DNS-over-HTTPS: Control the mode of DNS-over-HTTPS (Device) is set to Enabled: Disable DNS-over-HTTPS | Medium |
| MP.JL.ASDEDGEINT.061 | MicrosoftEdge.57 | Control where developer tools can be used is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.062 | MicrosoftEdge.58 | Control where developer tools can be used: Control where developer tools can be used (Device) is set to Enabled: Don't allow using the developer tools | Medium |
| MP.JL.ASDEDGEINT.063 | MicrosoftEdge.59 | Control whether Microsoft 365 Copilot Chat shows in the Microsoft Edge for Business toolbar is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.064 | MicrosoftEdge.60 | Control which apps cannot be opened in Microsoft Edge sidebar is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.065 | MicrosoftEdge.61 | Control which apps cannot be opened in Microsoft Edge sidebar: Control which apps cannot be opened in Microsoft Edge sidebar (Device) is set to Enabled: * | Medium |
| MP.JL.ASDEDGEINT.066 | MicrosoftEdge.62 | Controls the availability of browsing with Copilot in Microsoft Edge. is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.067 | DefaultSearchProvider.1 | Default search provider name is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.068 | DefaultSearchProvider.2 | Default search provider name: Default search provider name (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.069 | DefaultSearchProvider.3 | Default search provider search URL is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.070 | DefaultSearchProvider.4 | Default search provider search URL: Default search provider search URL (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.071 | DefaultSearchProvider.5 | Default search provider URL for suggestions is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.072 | DefaultSearchProvider.6 | Enable the default search provider is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.073 | Downloads.1 | Enable insecure download warnings is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.074 | MicrosoftEdge.63 | Edge 3P SERP Telemetry Enabled is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.075 | EdgeWebsiteTypoProtection.1 | Prevent bypassing Edge Website Typo Protection prompts for sites is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.076 | EdgeWorkspaces.1 | Enable Workspaces is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.077 | MicrosoftEdge.64 | Enable AutoFill for addresses is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.078 | MicrosoftEdge.65 | Enable AutoFill for payment instruments is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.079 | MicrosoftEdge.66 | Enable clipboard suggestions in the address bar is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.080 | MicrosoftEdge.67 | Enable Copilot address bar suggestions is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.081 | MicrosoftEdge.68 | Enable Drop feature in Microsoft Edge is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.082 | MicrosoftEdge.69 | Enable guest mode is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.083 | MicrosoftEdge.70 | Enable Microsoft Bing trending suggestions in the address bar is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.084 | MicrosoftEdge.71 | Enable open in sidebar is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.085 | MicrosoftEdge.72 | Enable resolution of navigation errors using a web service is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.086 | MicrosoftEdge.73 | Enable search suggestions is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.087 | MicrosoftEdge.74 | Enable sidebar customize is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.088 | MicrosoftEdge.75 | Enable tab organization suggestions is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.089 | MicrosoftEdge.76 | Enable the Collections feature is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.090 | MicrosoftEdge.77 | Enable the Copilot new tab page is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.091 | MicrosoftEdge.78 | Enable upload files from mobile in Microsoft Edge desktop is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.092 | MicrosoftEdge.79 | Enable Windows to search local Microsoft Edge browsing data is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.093 | MicrosoftEdge.80 | Enables DALL-E themes generation is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.094 | MicrosoftEdge.81 | Enables default browser settings campaigns is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.095 | MicrosoftEdge.82 | Enables Microsoft Edge mini menu is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.096 | MicrosoftEdge.83 | Enhance the security state in Microsoft Edge is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.097 | MicrosoftEdge.84 | Enhance the security state in Microsoft Edge: Enhance the security state in Microsoft Edge (Device) is set to Enabled: Balanced mode or Strict mode | Medium |
| MP.JL.ASDEDGEINT.098 | Experimentation.1 | Configure users ability to override feature flags is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.099 | Experimentation.2 | Configure users ability to override feature flags: Configure users ability to override feature flags (Device) is set to Enabled: Prevent users from overriding feature flags | Medium |
| MP.JL.ASDEDGEINT.100 | Extensions.1 | Allow specific extensions to be installed is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.101 | Extensions.2 | Allow specific extensions to be installed: Extension IDs to exempt from the block list (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.102 | Extensions.3 | Blocklist for extension install types is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.103 | Extensions.4 | Blocklist for extension install types: Blocklist for extension install types (Device) is set to Enabled: command_line, sideload | Medium |
| MP.JL.ASDEDGEINT.104 | Extensions.5 | Blocks external extensions from being installed is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.105 | Extensions.6 | Configure allowed extension types is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.106 | Extensions.7 | Configure allowed extension types: Types of extensions/apps that are allowed to be installed (Device) is set to Enabled: only extension or theme types | Medium |
| MP.JL.ASDEDGEINT.107 | Extensions.8 | Configure extension management settings is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.108 | Extensions.9 | Configure extension management settings: Configure extension management settings (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.109 | Extensions.10 | Control Manifest v2 extension availability is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.110 | Extensions.11 | Control Manifest v2 extension availability: Control Manifest v2 extension availability (Device) is set to Enabled: Manifest v2 is enabled for forced extensions only or Manifest v2 is disabled | Medium |
| MP.JL.ASDEDGEINT.111 | Extensions.12 | Control the availability of developer mode on extensions page is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.112 | Extensions.13 | Control the availability of developer mode on extensions page: Control the availability of developer mode on extensions page (Device) is set to Enabled: Do not allow the usage of developer mode on extensions page | Medium |
| MP.JL.ASDEDGEINT.113 | Extensions.14 | Control which extensions are installed silently is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.114 | Extensions.15 | Control which extensions are installed silently: Extension/App IDs and update URLs to be silently installed (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.115 | Extensions.16 | Specify extensions users must allow in order to navigate using InPrivate mode is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.116 | Extensions.17 | Specify extensions users must allow in order to navigate using InPrivate mode: Specify extensions users must allow in order to navigate using InPrivate mode (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.117 | GenerativeAI.1 | Settings for GenAI local foundational model is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.118 | GenerativeAI.2 | Settings for GenAI local foundational model: Settings for GenAI local foundational model (Device) is set to Enabled: Do not download model | Medium |
| MP.JL.ASDEDGEINT.119 | IdentityAndSignIn.1 | Enable implicit sign-in is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.120 | IdentityAndSignIn.2 | Enable sign-in to Microsoft Edge using non-Microsoft accounts is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.121 | MicrosoftEdge.85 | Intranet Redirection Behavior is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.122 | MicrosoftEdge.86 | Intranet Redirection Behavior: Intranet Redirection Behavior (Device) is set to Enabled: Disable DNS interception checks, with or without did-you-mean infobars | Medium |
| MP.JL.ASDEDGEINT.123 | Network.1 | Allow sites to make network requests to local network endpoints. is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.124 | Network.2 | Allow sites to make network requests to local network endpoints.: Allow sites to make network requests to local network endpoints. (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.125 | Network.3 | Allow sites to make network requests to the local device. is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.126 | Network.4 | Allow sites to make network requests to the local device.: Allow sites to make network requests to the local device. (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.127 | Network.5 | Block sites from making network requests to local network endpoints. is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.128 | Network.6 | Block sites from making network requests to local network endpoints.: Block sites from making network requests to local network endpoints. (Device) is set to Enabled: * | Medium |
| MP.JL.ASDEDGEINT.129 | Network.7 | Block sites from making network requests to the local device. is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.130 | Network.8 | Block sites from making network requests to the local device.: Block sites from making network requests to the local device. (Device) is set to Enabled: * | Medium |
| MP.JL.ASDEDGEINT.131 | MicrosoftEdge.87 | Notify a user that a browser restart is recommended or required for pending updates is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.132 | MicrosoftEdge.88 | Notify a user that a browser restart is recommended or required for pending updates: Notify a user that a browser restart is recommended or required for pending updates (Device) is set to Enabled: Required - Show a recurring prompt to the user indicating that a restart is required | Medium |
| MP.JL.ASDEDGEINT.133 | PasswordManagerAndProtection.1 | Allow users to be alerted if their passwords are found to be unsafe is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.134 | PasswordManagerAndProtection.2 | Allow users to get a strong password suggestion whenever they are creating an account online is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.135 | PasswordManagerAndProtection.3 | Enable exporting saved passwords from Password Manager is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.136 | PasswordManagerAndProtection.4 | Enable saving passkeys to the password manager is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.137 | PasswordManagerAndProtection.5 | Enable saving passwords to the password manager is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.138 | Performance.1 | Enable startup boost is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.139 | Profile.1 | Controls the display of the profile button label for the work or school profile is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.140 | MicrosoftEdge.89 | Relaunch browser quickly when the current version is outdated is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.141 | MicrosoftEdge.90 | Relaunch browser quickly when the current version is outdated: Time period (days): (Device) is set to Enabled: 7 | Medium |
| MP.JL.ASDEDGEINT.142 | MicrosoftEdge.91 | Restrict exposure of local IP address by WebRTC is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.143 | MicrosoftEdge.92 | Restrict exposure of local IP address by WebRTC: Restrict exposure of localhost IP address by WebRTC (Device) is set to Enabled: Allow public interface over http default route, or use TCP unless proxy server supports UDP (neither exposes the local IP address) | Medium |
| MP.JL.ASDEDGEINT.144 | MicrosoftEdge.93 | Restrict which accounts can be used to sign in to Microsoft Edge is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.145 | MicrosoftEdge.94 | Restrict which accounts can be used to sign in to Microsoft Edge: Restrict which accounts can be used as Microsoft Edge primary accounts (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.146 | ScarewareBlocker.1 | Configure Edge Scareware Blocker Protection is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.147 | ScarewareBlocker.2 | Configure Edge scareware blocker to block sites detected as potential tech scams is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.148 | ScarewareBlocker.3 | Configure Edge scareware blocker to share URLs of sites detected as potential tech scams with Microsoft Defender SmartScreen is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.149 | MicrosoftEdge.95 | Send required and optional diagnostic data about browser usage (Currently Unavailable) is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.150 | MicrosoftEdge.96 | Send required and optional diagnostic data about browser usage (Currently Unavailable): Send required and optional diagnostic data about browser usage (Device) (Currently Unavailable) is set to Enabled: Off (Not recommended) | Medium |
| MP.JL.ASDEDGEINT.151 | MicrosoftEdge.97 | Set the time period for update notifications is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.152 | MicrosoftEdge.98 | Set the time period for update notifications: Set the time period for update notifications: (Device) is set to Enabled: 86400000 or fewer | Medium |
| MP.JL.ASDEDGEINT.153 | MicrosoftEdge.99 | Shopping in Microsoft Edge Enabled is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.154 | MicrosoftEdge.100 | Show Hubs Sidebar is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.155 | MicrosoftEdge.101 | Show Microsoft Rewards experiences is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.156 | SmartScreen.1 | Configure the list of domains for which Microsoft Defender SmartScreen won't trigger warnings is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.157 | SmartScreen.2 | Configure the list of domains for which Microsoft Defender SmartScreen won't trigger warnings: Configure the list of domains for which SmartScreen won't trigger warnings (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.158 | SmartScreen.3 | Enable Microsoft Defender SmartScreen DNS requests is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.159 | SmartScreen.4 | Force Microsoft Defender SmartScreen checks on downloads from trusted sources is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.160 | StartupHomePageAndNewTabPage.1 | Action to take on Microsoft Edge startup is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.161 | StartupHomePageAndNewTabPage.2 | Action to take on Microsoft Edge startup: Action to take on Microsoft Edge startup (Device) is set to Enabled: Open a list of URLs | Medium |
| MP.JL.ASDEDGEINT.162 | StartupHomePageAndNewTabPage.3 | Allow Microsoft content on the new tab page is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.163 | StartupHomePageAndNewTabPage.4 | Allow quick links on the new tab page is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.164 | StartupHomePageAndNewTabPage.5 | Configure the background types allowed for the new tab page layout is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.165 | StartupHomePageAndNewTabPage.6 | Configure the background types allowed for the new tab page layout: New tab page experience (Device) is set to Enabled: Disable all background image types | Medium |
| MP.JL.ASDEDGEINT.166 | StartupHomePageAndNewTabPage.7 | Configure the home page URL is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.167 | StartupHomePageAndNewTabPage.8 | Configure the home page URL: Home page URL (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.168 | StartupHomePageAndNewTabPage.9 | Disable Bing chat entry-points on Microsoft Edge Enterprise new tab page is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.169 | StartupHomePageAndNewTabPage.10 | Hide App Launcher on Microsoft Edge new tab page is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.170 | StartupHomePageAndNewTabPage.11 | Hide the default top sites from the new tab page is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.171 | StartupHomePageAndNewTabPage.12 | Set the new tab page as the home page is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.172 | StartupHomePageAndNewTabPage.13 | Sites to open when the browser starts is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.173 | StartupHomePageAndNewTabPage.14 | Sites to open when the browser starts: Sites to open when the browser starts (Device) is set to Enabled: any value | Medium |
| MP.JL.ASDEDGEINT.174 | MicrosoftEdge.102 | Suggest similar pages when a webpage can’t be found is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.175 | MicrosoftEdge.103 | URL reporting in Edge diagnostic data enabled is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.176 | MicrosoftEdge.104 | Visual search enabled is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.177 | MicrosoftEdge.105 | Allow installation is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.178 | MicrosoftEdge.106 | Allow installation: Install Policy (Device) is set to Enabled: Force Installs (Machine-Wide) | Medium |
| MP.JL.ASDEDGEINT.179 | MicrosoftEdge.107 | Allow users in the Windows Insider Program to be enrolled in Edge Preview is set to Disabled | Medium |
| MP.JL.ASDEDGEINT.180 | MicrosoftEdge.108 | Let users update on metered connections is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.181 | MicrosoftEdge.109 | Let users update on metered connections: Metered Updates Policy (Device) is set to Enabled: Metered Updates Allowed | Medium |
| MP.JL.ASDEDGEINT.182 | MicrosoftEdge.110 | Specify uninstall behavior for Microsoft Edge is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.183 | MicrosoftEdge.111 | Specify uninstall behavior for Microsoft Edge: device_vendor_msft_policy_config_updatev127~policy~cat_edgeupdate~cat_applications~cat_microsoftedge_pol_uninstalledgemicrosoftedge_part_uninstalledgepolicy is set to Enabled: Disabled | Medium |
| MP.JL.ASDEDGEINT.184 | MicrosoftEdge.112 | Target Channel override is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.185 | MicrosoftEdge.113 | Target Channel override: Target Channel (Device) is set to Enabled: Stable | Medium |
| MP.JL.ASDEDGEINT.186 | MicrosoftEdge.114 | Update policy override is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.187 | MicrosoftEdge.115 | Update policy override: Policy (Device) is set to Enabled: Automatic silent updates only | Medium |
| MP.JL.ASDEDGEINT.188 | MicrosoftEdgeUpdate.1 | Control updater's communication with the Experimentation and Configuration Service is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.189 | MicrosoftEdgeUpdate.2 | Control updater's communication with the Experimentation and Configuration Service: Control updater's communication with Experimentation and Configuration Service (Device) is set to Enabled: Disable communication with the Experimentation and Configuration Service | Medium |
| MP.JL.ASDEDGEINT.190 | MicrosoftEdgeWebView2Runtime.1 | Update policy override is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.191 | MicrosoftEdgeWebView2Runtime.2 | Update policy override: Update Policy (Device) is set to Enabled: Always allow updates (recommended) | Medium |
| MP.JL.ASDEDGEINT.192 | Preferences.1 | Auto-update check period override is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.193 | Preferences.2 | Auto-update check period override: Minutes between update checks (Device) is set to Enabled: 1-60, but not 0 | Medium |
| MP.JL.ASDEDGEINT.194 | MicrosoftEdgeWebView2.1 | Control communication with the Experimentation and Configuration Service is set to Enabled | Medium |
| MP.JL.ASDEDGEINT.195 | MicrosoftEdgeWebView2.2 | Control communication with the Experimentation and Configuration Service: Control communication with the Experimentation and Configuration Service (Device) is set to Enabled: Disable communication with the Experimentation and Configuration Service | Medium |
