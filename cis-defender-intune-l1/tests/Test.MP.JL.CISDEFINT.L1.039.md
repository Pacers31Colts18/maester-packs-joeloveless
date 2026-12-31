#### Description

CIS Intune for Microsoft Defender Antivirus Benchmark, recommendation Defender.35 (Level 1).

The test passes when an assigned settings catalog policy for Windows sets **Defender > Oobe Enable Rtp And Sig Update** to **If you enable this setting, real-time protection and Security Intelligence Updates are enabled during OOBE.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Oobe Enable Rtp And Sig Update** and set it to **If you enable this setting, real-time protection and Security Intelligence Updates are enabled during OOBE.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/Defender-csp/)

<!--- Results --->
%TestResult%
