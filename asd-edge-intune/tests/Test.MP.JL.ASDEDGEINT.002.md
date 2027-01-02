#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Ads setting for sites with intrusive ads** to **Enabled**, with **Ads setting for sites with intrusive ads (Device)** set to **Block ads on sites with intrusive ads. (Default value)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Ads setting for sites with intrusive ads** and set it to **Enabled**, then set **Ads setting for sites with intrusive ads (Device)** to **Block ads on sites with intrusive ads. (Default value)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
