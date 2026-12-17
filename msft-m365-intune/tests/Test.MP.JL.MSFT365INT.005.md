#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation MSSecurityGuide.5.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > MS Security Guide > Restrict legacy JScript execution for Office** to **Enabled**, with **PowerPoint: (Device)** set to **69632** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **MS Security Guide** > **Restrict legacy JScript execution for Office** and set it to **Enabled**, then set **PowerPoint: (Device)** to **69632**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
