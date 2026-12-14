#### Description

DoD Microsoft Edge STIG, recommendation Content.4.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Content settings > Configure cookies** to **Enabled**, with **Configure cookies (Device)** set to **Keep cookies for the duration of the session** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Content settings** > **Configure cookies** and set it to **Enabled**, then set **Configure cookies (Device)** to **Keep cookies for the duration of the session**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
