#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation ApplicationsAndDevices.19.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Auto Play Policies > Turn off Autoplay** to **Enabled**, with **Turn off Autoplay on** set to **All drives** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Auto Play Policies** > **Turn off Autoplay** and set it to **Enabled**, then set **Turn off Autoplay on** to **All drives**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-autoplay#autoplay-turnoffautoplay)

<!--- Results --->
%TestResult%
