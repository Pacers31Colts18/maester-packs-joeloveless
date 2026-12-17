#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation TrustCenter.47.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Word 2016 > Word Options > Security > Trust Center > Scan encrypted macros in Word Open XML documents (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_word16v2~policy~l\_microsoftofficeword~l\_wordoptions~l\_security~l\_trustcenter\_l\_determinewhethertoforceencryptedword\_l\_determinewhethertoforceencryptedworddropid** set to **Scan encrypted macros (default)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Word 2016** > **Word Options** > **Security** > **Trust Center** > **Scan encrypted macros in Word Open XML documents (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_word16v2~policy~l\_microsoftofficeword~l\_wordoptions~l\_security~l\_trustcenter\_l\_determinewhethertoforceencryptedword\_l\_determinewhethertoforceencryptedworddropid** to **Scan encrypted macros (default)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
