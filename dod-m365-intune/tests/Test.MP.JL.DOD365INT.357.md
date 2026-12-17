#### Description

DoD Microsoft Office 365 ProPlus STIG, recommendation TrustCenter.24.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Publisher 2016 > Security > Trust Center > Disable Trust Bar Notification for unsigned application add-ins and block them (User) (deprecated)** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Publisher 2016** > **Security** > **Trust Center** > **Disable Trust Bar Notification for unsigned application add-ins and block them (User) (deprecated)** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
