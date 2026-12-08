#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation InternetExplorer.112.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Internet Explorer > Internet Control Panel > Security Page > Restricted Sites Zone > Allow only approved domains to use ActiveX controls without prompt** to **Enabled**, with **Only allow approved domains to use ActiveX controls without prompt** set to **Enable** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Internet Explorer** > **Internet Control Panel** > **Security Page** > **Restricted Sites Zone** > **Allow only approved domains to use ActiveX controls without prompt** and set it to **Enabled**, then set **Only allow approved domains to use ActiveX controls without prompt** to **Enable**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-internetexplorer#internetexplorer-restrictedsiteszoneallowonlyapproveddomainstouseactivexcontrols)

<!--- Results --->
%TestResult%
