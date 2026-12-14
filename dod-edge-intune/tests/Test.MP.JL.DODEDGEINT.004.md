#### Description

DoD Microsoft Edge STIG, recommendation MicrosoftEdge.4.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Allow download restrictions** to **Enabled**, with **Download restrictions (Device)** set to **Block malicious downloads and dangerous file types, Block potentially dangerous or unwanted downloads and dangerous file types, or Block all downloads** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Allow download restrictions** and set it to **Enabled**, then set **Download restrictions (Device)** to **Block malicious downloads and dangerous file types, Block potentially dangerous or unwanted downloads and dangerous file types, or Block all downloads**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
