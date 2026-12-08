#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation InternetExplorer.116.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Internet Explorer > Internet Control Panel > Security Page > Restricted Sites Zone > Allow script-initiated windows without size or position constraints** to **Enabled**, with **Allow script-initiated windows without size or position constraints** set to **Disable** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Internet Explorer** > **Internet Control Panel** > **Security Page** > **Restricted Sites Zone** > **Allow script-initiated windows without size or position constraints** and set it to **Enabled**, then set **Allow script-initiated windows without size or position constraints** to **Disable**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-internetexplorer#internetexplorer-restrictedsiteszoneallowscriptinitiatedwindows)

<!--- Results --->
%TestResult%
