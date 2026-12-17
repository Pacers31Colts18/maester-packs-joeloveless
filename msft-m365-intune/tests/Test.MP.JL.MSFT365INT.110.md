#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Security.28.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 > Security Settings > Macro Runtime Scan Scope (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_office16v2~policy~l\_microsoftofficesystem~l\_securitysettings\_l\_macroruntimescanscope\_l\_macroruntimescanscopeenum** set to **Enable for all documents** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016** > **Security Settings** > **Macro Runtime Scan Scope (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_office16v2~policy~l\_microsoftofficesystem~l\_securitysettings\_l\_macroruntimescanscope\_l\_macroruntimescanscopeenum** to **Enable for all documents**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
