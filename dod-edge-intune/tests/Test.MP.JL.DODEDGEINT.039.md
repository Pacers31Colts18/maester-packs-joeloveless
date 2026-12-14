#### Description

DoD Microsoft Edge STIG, recommendation Content.6.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Content settings > Control use of the Web Bluetooth API** to **Enabled**, with **Control use of the Web Bluetooth API (Device)** set to **Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Content settings** > **Control use of the Web Bluetooth API** and set it to **Enabled**, then set **Control use of the Web Bluetooth API (Device)** to **Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
