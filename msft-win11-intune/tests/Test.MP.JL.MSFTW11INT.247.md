#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation InternetExplorer.172.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Internet Explorer > Internet Control Panel > Security Page > Restricted Sites Zone > Web sites in less privileged Web content zones can navigate into this zone** to **Enabled**, with **Web sites in less privileged Web content zones can navigate into this zone** set to **Disable** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Internet Explorer** > **Internet Control Panel** > **Security Page** > **Restricted Sites Zone** > **Web sites in less privileged Web content zones can navigate into this zone** and set it to **Enabled**, then set **Web sites in less privileged Web content zones can navigate into this zone** to **Disable**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-internetexplorer#internetexplorer-restrictedsiteszoneallowlessprivilegedsites)

<!--- Results --->
%TestResult%
