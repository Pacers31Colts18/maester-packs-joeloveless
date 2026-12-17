#### Description

DoD Microsoft Office 365 ProPlus STIG, recommendation Security.9.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 > Security Settings > ActiveX Control Initialization (User)** to **Enabled**, with **ActiveX Control Initialization: (User)** set to **4, 6** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016** > **Security Settings** > **ActiveX Control Initialization (User)** and set it to **Enabled**, then set **ActiveX Control Initialization: (User)** to **4, 6**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
