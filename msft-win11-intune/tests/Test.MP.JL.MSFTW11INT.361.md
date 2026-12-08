#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation DefenderSecurity.6.

The test passes when an assigned settings catalog policy for Windows sets **Defender > Quick Scan Include Exclusions** to **If you set this setting to 1, all files and directories that are excluded from real-time protection using contextual exclusions are scanned during a quick scan.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Quick Scan Include Exclusions** and set it to **If you set this setting to 1, all files and directories that are excluded from real-time protection using contextual exclusions are scanned during a quick scan.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/Defender-csp/)

<!--- Results --->
%TestResult%
