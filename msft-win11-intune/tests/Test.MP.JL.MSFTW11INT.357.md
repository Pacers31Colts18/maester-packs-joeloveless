#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation MicrosoftDefenderAntivirus.13.

The test passes when an assigned settings catalog policy for Windows sets **Defender > Hide Exclusions From Local Admins** to **If you enable this setting, local admins will no longer be able to see the exclusion list in Windows Security App or via PowerShell.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Hide Exclusions From Local Admins** and set it to **If you enable this setting, local admins will no longer be able to see the exclusion list in Windows Security App or via PowerShell.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/Defender-csp/)

<!--- Results --->
%TestResult%
