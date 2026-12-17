#### Description

DoD Microsoft Office 365 ProPlus STIG, recommendation TrustCenter.13.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 > Trust Center > Configure the level of client software diagnostic data sent by Office to Microsoft (User)** to **Enabled**, with **Type of diagnostic data: (User)** set to **Neither** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016** > **Trust Center** > **Configure the level of client software diagnostic data sent by Office to Microsoft (User)** and set it to **Enabled**, then set **Type of diagnostic data: (User)** to **Neither**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
