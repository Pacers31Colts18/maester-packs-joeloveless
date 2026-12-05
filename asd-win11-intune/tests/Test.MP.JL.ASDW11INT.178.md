#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation GroupPolicyProcessing.1.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Network > Network Provider > Hardened UNC Paths** to **Enabled**, with **Name** set to **RequireMutualAuthentication=1,RequireIntegrity=1** and **Value** set to **\\\\\*\\NETLOGON, \\\\\*\\SYSVOL** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Network** > **Network Provider** > **Hardened UNC Paths** and set it to **Enabled**, then set **Name** to **RequireMutualAuthentication=1,RequireIntegrity=1** and **Value** to **\\\\\*\\NETLOGON, \\\\\*\\SYSVOL**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-connectivity#connectivity-hardeneduncpaths)

<!--- Results --->
%TestResult%
