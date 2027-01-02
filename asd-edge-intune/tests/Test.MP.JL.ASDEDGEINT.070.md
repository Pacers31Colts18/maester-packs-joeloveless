#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation DefaultSearchProvider.4.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Default search provider > Default search provider search URL** to **Enabled**, with **Default search provider search URL (Device)** set to **any value** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Default search provider** > **Default search provider search URL** and set it to **Enabled**, then set **Default search provider search URL (Device)** to **any value**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
