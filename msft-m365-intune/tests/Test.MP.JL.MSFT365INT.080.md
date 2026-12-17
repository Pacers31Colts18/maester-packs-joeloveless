#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Customize.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 > Customize > Disable UI extending from documents and templates (User)** to **Enabled**, with **Disallow in PowerPoint (User)** set to **True** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016** > **Customize** > **Disable UI extending from documents and templates (User)** and set it to **Enabled**, then set **Disallow in PowerPoint (User)** to **True**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
