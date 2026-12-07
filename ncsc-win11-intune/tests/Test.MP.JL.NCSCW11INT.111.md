#### Description

NCSC Device Security Guidance - Windows 11, recommendation Edge.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Allow download restrictions** to **Enabled**, with **Download restrictions (Device)** set to **Block dangerous downloads** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Allow download restrictions** and set it to **Enabled**, then set **Download restrictions (Device)** to **Block dangerous downloads**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
