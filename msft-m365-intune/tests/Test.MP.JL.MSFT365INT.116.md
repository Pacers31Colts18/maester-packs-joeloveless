#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Server.1.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 > Server Settings > Disable the Office client from polling the SharePoint Server for published links (User)** to **Enabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016** > **Server Settings** > **Disable the Office client from polling the SharePoint Server for published links (User)** and set it to **Enabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
