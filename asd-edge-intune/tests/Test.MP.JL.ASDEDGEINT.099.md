#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation Experimentation.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Experimentation > Configure users ability to override feature flags** to **Enabled**, with **Configure users ability to override feature flags (Device)** set to **Prevent users from overriding feature flags** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Experimentation** > **Configure users ability to override feature flags** and set it to **Enabled**, then set **Configure users ability to override feature flags (Device)** to **Prevent users from overriding feature flags**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
