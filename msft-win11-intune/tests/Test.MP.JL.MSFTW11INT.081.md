#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation InternetExplorer.6.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Internet Explorer > Internet Control Panel > Advanced Page > Turn off encryption support** to **Enabled**, with **Secure Protocol combinations** set to **Use TLS 1.2 and TLS 1.3** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Internet Explorer** > **Internet Control Panel** > **Advanced Page** > **Turn off encryption support** and set it to **Enabled**, then set **Secure Protocol combinations** to **Use TLS 1.2 and TLS 1.3**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-internetexplorer#internetexplorer-disableencryptionsupport)

<!--- Results --->
%TestResult%
