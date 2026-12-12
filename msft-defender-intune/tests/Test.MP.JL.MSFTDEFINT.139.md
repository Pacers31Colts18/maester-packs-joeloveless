#### Description

Microsoft Defender for Endpoint Security Baseline - v24H1, recommendation SmartScreen.5.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > SmartScreen settings > Force Microsoft Defender SmartScreen checks on downloads from trusted sources** to **Enabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **SmartScreen settings** > **Force Microsoft Defender SmartScreen checks on downloads from trusted sources** and set it to **Enabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
