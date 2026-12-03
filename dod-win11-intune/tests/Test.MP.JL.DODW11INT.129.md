#### Description

DoD Windows 11 STIG, recommendation WN11-SO-000095.

The test passes when an assigned settings catalog policy for Windows sets **Local Policies Security Options > Interactive Logon Smart Card Removal Behavior** to **Lock Workstation or Force Logoff**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Local Policies Security Options** > **Interactive Logon Smart Card Removal Behavior** and set it to **Lock Workstation or Force Logoff**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-LocalPoliciesSecurityOptions#interactivelogon_smartcardremovalbehavior)

<!--- Results --->
%TestResult%
