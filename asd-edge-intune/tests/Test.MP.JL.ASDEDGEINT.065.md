#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.61.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Control which apps cannot be opened in Microsoft Edge sidebar** to **Enabled**, with **Control which apps cannot be opened in Microsoft Edge sidebar (Device)** set to **\*** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Control which apps cannot be opened in Microsoft Edge sidebar** and set it to **Enabled**, then set **Control which apps cannot be opened in Microsoft Edge sidebar (Device)** to **\***.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
