#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation IESecurity.195.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 (Machine) > Security Settings > IE Security > Scripted Window Security Restrictions** to **Enabled**, with **spDesign.exe (Device)** set to **True** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016 (Machine)** > **Security Settings** > **IE Security** > **Scripted Window Security Restrictions** and set it to **Enabled**, then set **spDesign.exe (Device)** to **True**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
