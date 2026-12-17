#### Description

DoD Microsoft Office 365 ProPlus STIG, recommendation Security.23.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft PowerPoint 2016 > PowerPoint Options > Security > Run Programs (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_ppt16v2~policy~l\_microsoftofficepowerpoint~l\_powerpointoptions~l\_security\_l\_runprograms\_l\_empty** set to **disable (don't run any programs)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft PowerPoint 2016** > **PowerPoint Options** > **Security** > **Run Programs (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_ppt16v2~policy~l\_microsoftofficepowerpoint~l\_powerpointoptions~l\_security\_l\_runprograms\_l\_empty** to **disable (don't run any programs)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
