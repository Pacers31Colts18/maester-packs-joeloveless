#### Description

DoD Microsoft Edge STIG, recommendation Content.12.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Content settings > Default pop-up window setting** to **Enabled**, with **Default pop-up window setting (Device)** set to **Do not allow any site to show popups** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Content settings** > **Default pop-up window setting** and set it to **Enabled**, then set **Default pop-up window setting (Device)** to **Do not allow any site to show popups**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
