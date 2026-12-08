#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation InternetExplorer.162.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Internet Explorer > Internet Control Panel > Security Page > Restricted Sites Zone > Turn on Cross-Site Scripting Filter** to **Enabled**, with **Turn on Cross-Site Scripting (XSS) Filter** set to **Enable** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Internet Explorer** > **Internet Control Panel** > **Security Page** > **Restricted Sites Zone** > **Turn on Cross-Site Scripting Filter** and set it to **Enabled**, then set **Turn on Cross-Site Scripting (XSS) Filter** to **Enable**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-internetexplorer#internetexplorer-restrictedsiteszoneenablecrosssitescriptingfilter)

<!--- Results --->
%TestResult%
