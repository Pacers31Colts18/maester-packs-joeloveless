#### Description

DoD Windows 11 STIG, recommendation WN11-SO-000020.

The test passes when an assigned settings catalog policy for Windows sets **Local Policies Security Options > Accounts Rename Administrator Account** to any value other than **Administrator**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Local Policies Security Options** > **Accounts Rename Administrator Account** and set it to any value other than **Administrator**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-LocalPoliciesSecurityOptions#accounts_renameadministratoraccount)

<!--- Results --->
%TestResult%
