#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation AuditEventManagement.27.

The test passes when an assigned settings catalog policy for Windows sets **Local Policies Security Options > Audit Force Audit Policy Subcategory Settings To Override Audit Policy Category Settings** to **1**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Local Policies Security Options** > **Audit Force Audit Policy Subcategory Settings To Override Audit Policy Category Settings** and set it to **1**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-LocalPoliciesSecurityOptions#audit_forceauditpolicysubcategorysettingstooverrideauditpolicycategorysettings)

<!--- Results --->
%TestResult%
