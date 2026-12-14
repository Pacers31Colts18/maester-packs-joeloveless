#### Description

DoD Microsoft Edge STIG, recommendation Content.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Content settings > Allow pop-up windows on specific sites** to **Enabled**, with **Allow pop-up windows on specific sites (Device)** set to **[\*.]mil, [\*.]gov** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Content settings** > **Allow pop-up windows on specific sites** and set it to **Enabled**, then set **Allow pop-up windows on specific sites (Device)** to **[\*.]mil, [\*.]gov**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
