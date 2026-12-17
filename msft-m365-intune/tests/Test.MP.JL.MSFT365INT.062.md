#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation TrustCenter.6.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Excel 2016 > Excel Options > Security > Trust Center > Block Excel XLL Add-ins that come from an untrusted source (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_excel16v8~policy~l\_microsoftofficeexcel~l\_exceloptions~l\_security~l\_trustcenter\_l\_blockxllfrominternet\_l\_blockxllfrominternetenum** set to **Block** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Excel 2016** > **Excel Options** > **Security** > **Trust Center** > **Block Excel XLL Add-ins that come from an untrusted source (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_excel16v8~policy~l\_microsoftofficeexcel~l\_exceloptions~l\_security~l\_trustcenter\_l\_blockxllfrominternet\_l\_blockxllfrominternetenum** to **Block**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
