#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Security.39.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft PowerPoint 2016 > PowerPoint Options > Security > OLE Active Content (User)** to **Enabled**, with **user\_vendor\_msft\_policy\_config\_ppt16v5~policy~l\_microsoftofficepowerpoint~l\_powerpointoptions~l\_security\_l\_oleactions\_l\_empty** set to **disable (don't allow activating OLE Active Content)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft PowerPoint 2016** > **PowerPoint Options** > **Security** > **OLE Active Content (User)** and set it to **Enabled**, then set **user\_vendor\_msft\_policy\_config\_ppt16v5~policy~l\_microsoftofficepowerpoint~l\_powerpointoptions~l\_security\_l\_oleactions\_l\_empty** to **disable (don't allow activating OLE Active Content)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
