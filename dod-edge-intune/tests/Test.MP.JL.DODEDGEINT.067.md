#### Description

DoD Microsoft Edge STIG, recommendation MicrosoftEdge.50.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Manage Search Engines** to **Enabled**, with **Manage Search Engines (Device)** set to **[{"allow\_search\_engine\_discovery": false},{"is\_default": true,"name": "Microsoft Bing","keyword": "bing","search\_url": "https://www.bing.com/search?q={searchTerms}"},{"name": "Google","keyword": "google","search\_url": "https://www.google.com/search?q={searchTerms}"}]** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Manage Search Engines** and set it to **Enabled**, then set **Manage Search Engines (Device)** to **[{"allow\_search\_engine\_discovery": false},{"is\_default": true,"name": "Microsoft Bing","keyword": "bing","search\_url": "https://www.bing.com/search?q={searchTerms}"},{"name": "Google","keyword": "google","search\_url": "https://www.google.com/search?q={searchTerms}"}]**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
