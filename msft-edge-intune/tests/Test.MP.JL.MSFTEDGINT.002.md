#### Description

Microsoft Security Baseline for Microsoft Edge - v139, recommendation Extensions.1.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Extensions > Control which extensions cannot be installed** to **Enabled**, with **Extension IDs the user should be prevented from installing (or \* for all) (Device)** set to **\*** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Extensions** > **Control which extensions cannot be installed** and set it to **Enabled**, then set **Extension IDs the user should be prevented from installing (or \* for all) (Device)** to **\***.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
