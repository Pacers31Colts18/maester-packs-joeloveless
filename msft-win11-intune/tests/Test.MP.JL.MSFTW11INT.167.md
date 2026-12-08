#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation InternetExplorer.92.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Internet Explorer > Internet Control Panel > Security Page > Locked- Down Restricted Sites Zone > Turn on SmartScreen Filter scan** to **Enabled**, with **Use SmartScreen Filter** set to **Enable** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Internet Explorer** > **Internet Control Panel** > **Security Page** > **Locked- Down Restricted Sites Zone** > **Turn on SmartScreen Filter scan** and set it to **Enabled**, then set **Use SmartScreen Filter** to **Enable**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-internetexplorer#internetexplorer-lockeddownrestrictedsiteszoneallowsmartscreenie)

<!--- Results --->
%TestResult%
