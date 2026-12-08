#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation InternetExplorer.197.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Internet Explorer > Prevent managing SmartScreen Filter** to **Enabled**, with **Select SmartScreen Filter mode** set to **On** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Internet Explorer** > **Prevent managing SmartScreen Filter** and set it to **Enabled**, then set **Select SmartScreen Filter mode** to **On**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-internetexplorer#internetexplorer-preventmanagingsmartscreenfilter)

<!--- Results --->
%TestResult%
