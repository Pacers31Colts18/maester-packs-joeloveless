#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation SecurityForm.8.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Outlook 2016 > Security > Security Form Settings > Outlook Security Mode (User)** to **Enabled**, with **Configure Outlook object model prompt When accessing the Formula property of a UserProperty object (User)** set to **Enabled** and **Guard behavior: (User)** set to **Automatically Deny** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Outlook 2016** > **Security** > **Security Form Settings** > **Outlook Security Mode (User)** and set it to **Enabled**, then set **Configure Outlook object model prompt When accessing the Formula property of a UserProperty object (User)** to **Enabled** and **Guard behavior: (User)** to **Automatically Deny**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
