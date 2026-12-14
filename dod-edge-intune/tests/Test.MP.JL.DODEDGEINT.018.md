#### Description

DoD Microsoft Edge STIG, recommendation MicrosoftEdge.18.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Allow media autoplay on specific sites** to **Enabled**, with **Allow media autoplay on specific sites (Device)** set to **[\*.]gov, [\*.]mil** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Allow media autoplay on specific sites** and set it to **Enabled**, then set **Allow media autoplay on specific sites (Device)** to **[\*.]gov, [\*.]mil**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
