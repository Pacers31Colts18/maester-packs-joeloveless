#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation SecurityForm.18.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Outlook 2016 > Security > Security Form Settings > Outlook Security Mode (User)** to **Enabled**, with **Allow Active X One Off Forms (User)** set to **Enabled** and **Sets which ActiveX controls to allow.** set to **Load only Outlook Controls** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Outlook 2016** > **Security** > **Security Form Settings** > **Outlook Security Mode (User)** and set it to **Enabled**, then set **Allow Active X One Off Forms (User)** to **Enabled** and **Sets which ActiveX controls to allow.** to **Load only Outlook Controls**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
