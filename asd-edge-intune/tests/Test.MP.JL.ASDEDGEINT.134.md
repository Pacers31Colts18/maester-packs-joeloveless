#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation PasswordManagerAndProtection.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Password manager and protection > Allow users to get a strong password suggestion whenever they are creating an account online** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Password manager and protection** > **Allow users to get a strong password suggestion whenever they are creating an account online** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
