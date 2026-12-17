#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Security.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Excel 2016 > Excel Options > Security > Force file extension to match file type (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_excel16v2~policy~l\_microsoftofficeexcel~l\_exceloptions~l\_security\_l\_forcefileextenstionstomatch\_l\_empty** set to **Always match file type** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Excel 2016** > **Excel Options** > **Security** > **Force file extension to match file type (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_excel16v2~policy~l\_microsoftofficeexcel~l\_exceloptions~l\_security\_l\_forcefileextenstionstomatch\_l\_empty** to **Always match file type**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
