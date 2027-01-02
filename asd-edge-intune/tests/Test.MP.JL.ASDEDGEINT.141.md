#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.90.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Relaunch browser quickly when the current version is outdated** to **Enabled**, with **Time period (days): (Device)** set to **7** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Relaunch browser quickly when the current version is outdated** and set it to **Enabled**, then set **Time period (days): (Device)** to **7**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
