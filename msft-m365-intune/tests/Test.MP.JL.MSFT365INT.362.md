#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation ProtectedView.11.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft PowerPoint 2016 > PowerPoint Options > Security > Trust Center > Protected View > Set document behavior if file validation fails (User)** to **Enabled**, with **Checked: Allow edit.  Unchecked: Do not allow edit. (User)** set to **False** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft PowerPoint 2016** > **PowerPoint Options** > **Security** > **Trust Center** > **Protected View** > **Set document behavior if file validation fails (User)** and set it to **Enabled**, then set **Checked: Allow edit.  Unchecked: Do not allow edit. (User)** to **False**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
