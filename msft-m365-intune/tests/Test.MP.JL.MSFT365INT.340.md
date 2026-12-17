#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation SecurityForm.28.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Outlook 2016 > Security > Security Form Settings > Outlook Security Mode (User)** to **Enabled**, with **Security setting for macros (User)** set to **Enabled** and **Security Level (User)** set to **Warn for signed, disable unsigned, or Never warn, disable all** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Outlook 2016** > **Security** > **Security Form Settings** > **Outlook Security Mode (User)** and set it to **Enabled**, then set **Security setting for macros (User)** to **Enabled** and **Security Level (User)** to **Warn for signed, disable unsigned, or Never warn, disable all**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
