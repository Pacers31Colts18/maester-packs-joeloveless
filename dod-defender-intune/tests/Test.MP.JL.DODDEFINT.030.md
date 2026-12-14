#### Description

DoD Microsoft Defender Antivirus STIG, recommendation Scan.4.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Microsoft Defender Antivirus > Scan > Specify the day of the week to run a scheduled scan** to **Enabled**, with **Specify the day of the week to run a scheduled scan** set to **Every Day** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Microsoft Defender Antivirus** > **Scan** > **Specify the day of the week to run a scheduled scan** and set it to **Enabled**, then set **Specify the day of the week to run a scheduled scan** to **Every Day**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-admx-microsoftdefenderantivirus#admx-microsoftdefenderantivirus-scan-scheduleday)

<!--- Results --->
%TestResult%
