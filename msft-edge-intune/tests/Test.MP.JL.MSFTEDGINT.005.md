#### Description

Microsoft Security Baseline for Microsoft Edge - v139, recommendation NativeMessaging.1.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Native Messaging > Allow user-level native messaging hosts (installed without admin permissions)** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Native Messaging** > **Allow user-level native messaging hosts (installed without admin permissions)** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
