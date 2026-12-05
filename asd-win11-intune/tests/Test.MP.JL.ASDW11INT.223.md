#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation PowerShell.1.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Windows Power Shell > Turn on Module Logging** to **Enabled**, with **Module Names** set to **\*** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Windows Power Shell** > **Turn on Module Logging** and set it to **Enabled**, then set **Module Names** to **\***.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-admx-powershellexecutionpolicy#admx-powershellexecutionpolicy-enablemodulelogging)

<!--- Results --->
%TestResult%
