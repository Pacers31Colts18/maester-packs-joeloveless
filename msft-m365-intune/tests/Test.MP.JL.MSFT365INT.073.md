#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Security.4.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Excel 2016 > Excel Options > Security > Scan encrypted macros in Excel Open XML workbooks (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_excel16v2~policy~l\_microsoftofficeexcel~l\_exceloptions~l\_security\_l\_determinewhethertoforceencryptedexcel\_l\_determinewhethertoforceencryptedexceldropid** set to **Scan encrypted macros (default)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Excel 2016** > **Excel Options** > **Security** > **Scan encrypted macros in Excel Open XML workbooks (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_excel16v2~policy~l\_microsoftofficeexcel~l\_exceloptions~l\_security\_l\_determinewhethertoforceencryptedexcel\_l\_determinewhethertoforceencryptedexceldropid** to **Scan encrypted macros (default)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
