#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation TrustCenter.4.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Access 2016 > Application Settings > Security > Trust Center > VBA Macro Notification Settings (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_access16v2~policy~l\_microsoftofficeaccess~l\_applicationsettings~l\_security~l\_trustcenter\_l\_vbawarningspolicy\_l\_empty** set to **Disable all except digitally signed macros, or Disable all without notification** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Access 2016** > **Application Settings** > **Security** > **Trust Center** > **VBA Macro Notification Settings (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_access16v2~policy~l\_microsoftofficeaccess~l\_applicationsettings~l\_security~l\_trustcenter\_l\_vbawarningspolicy\_l\_empty** to **Disable all except digitally signed macros, or Disable all without notification**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
