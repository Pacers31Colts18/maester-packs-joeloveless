#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.111.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge Update > Applications > Microsoft Edge > Specify uninstall behavior for Microsoft Edge** to **Enabled**, with **device\_vendor\_msft\_policy\_config\_updatev127~policy~cat\_edgeupdate~cat\_applications~cat\_microsoftedge\_pol\_uninstalledgemicrosoftedge\_part\_uninstalledgepolicy** set to **Disabled** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge Update** > **Applications** > **Microsoft Edge** > **Specify uninstall behavior for Microsoft Edge** and set it to **Enabled**, then set **device\_vendor\_msft\_policy\_config\_updatev127~policy~cat\_edgeupdate~cat\_applications~cat\_microsoftedge\_pol\_uninstalledgemicrosoftedge\_part\_uninstalledgepolicy** to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
