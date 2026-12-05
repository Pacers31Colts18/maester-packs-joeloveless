#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation MicrosoftAccounts.3.

The test passes when an assigned settings catalog policy for Windows sets **System > Disable One Drive File Sync** to **Sync disabled.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **System** > **Disable One Drive File Sync** and set it to **Sync disabled.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-System#disableonedrivefilesync)

<!--- Results --->
%TestResult%
