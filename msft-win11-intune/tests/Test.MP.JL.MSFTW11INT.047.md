#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation WindowsSystem.5.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > System > Internet Communication Management > Internet Communication settings > Turn off Internet download for Web publishing and online ordering wizards** to **Enabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **System** > **Internet Communication Management** > **Internet Communication settings** > **Turn off Internet download for Web publishing and online ordering wizards** and set it to **Enabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-connectivity#connectivity-disableinternetdownloadforwebpublishingandonlineorderingwizards)

<!--- Results --->
%TestResult%
