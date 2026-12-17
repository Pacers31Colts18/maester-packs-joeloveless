#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Security.11.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 > Security Settings > Allow VBA to load typelib references by path from untrusted intranet locations (User)** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016** > **Security Settings** > **Allow VBA to load typelib references by path from untrusted intranet locations (User)** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
