#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation AuditEventManagement.16.

The test passes when an assigned settings catalog policy for Windows sets **Auditing > Account Logon Logoff Audit Logon** to **Success+ Failure**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Auditing** > **Account Logon Logoff Audit Logon** and set it to **Success+ Failure**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Audit#accountlogonlogoff_auditlogon)

<!--- Results --->
%TestResult%
