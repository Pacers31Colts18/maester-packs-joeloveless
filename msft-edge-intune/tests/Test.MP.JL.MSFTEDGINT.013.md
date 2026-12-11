#### Description

Microsoft Security Baseline for Microsoft Edge - v139, recommendation MicrosoftEdge.4.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Dynamic Code Settings** to **Enabled**, with **Dynamic Code Settings (Device)** set to **Prevent the browser process from creating dynamic code** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Dynamic Code Settings** and set it to **Enabled**, then set **Dynamic Code Settings (Device)** to **Prevent the browser process from creating dynamic code**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
