#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation AuditingAndLogging.9.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Windows Power Shell > Turn on PowerShell Script Block Logging** to **Enabled**, with **Log script block invocation start / stop events** set to **False** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Windows Power Shell** > **Turn on PowerShell Script Block Logging** and set it to **Enabled**, then set **Log script block invocation start / stop events** to **False**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-windowspowershell#windowspowershell-turnonpowershellscriptblocklogging)

<!--- Results --->
%TestResult%
