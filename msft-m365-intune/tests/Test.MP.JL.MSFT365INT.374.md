#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Security.36.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft PowerPoint 2016 > PowerPoint Options > Security > Scan encrypted macros in PowerPoint Open XML presentations (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_ppt16v2~policy~l\_microsoftofficepowerpoint~l\_powerpointoptions~l\_security\_l\_determinewhethertoforceencryptedppt\_l\_determinewhethertoforceencryptedpptdropid** set to **Scan encrypted macros (default)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft PowerPoint 2016** > **PowerPoint Options** > **Security** > **Scan encrypted macros in PowerPoint Open XML presentations (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_ppt16v2~policy~l\_microsoftofficepowerpoint~l\_powerpointoptions~l\_security\_l\_determinewhethertoforceencryptedppt\_l\_determinewhethertoforceencryptedpptdropid** to **Scan encrypted macros (default)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
