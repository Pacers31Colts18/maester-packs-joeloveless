#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation ScarewareBlocker.3.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Scareware Blocker settings > Configure Edge scareware blocker to share URLs of sites detected as potential tech scams with Microsoft Defender SmartScreen** to **Enabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Scareware Blocker settings** > **Configure Edge scareware blocker to share URLs of sites detected as potential tech scams with Microsoft Defender SmartScreen** and set it to **Enabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
