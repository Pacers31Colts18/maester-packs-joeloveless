#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation LocalSecurity.14.

The test passes when an assigned settings catalog policy for Windows sets **Local Policies Security Options > Interactive Logon Smart Card Removal Behavior** to **Lock Workstation**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Local Policies Security Options** > **Interactive Logon Smart Card Removal Behavior** and set it to **Lock Workstation**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-LocalPoliciesSecurityOptions#interactivelogon_smartcardremovalbehavior)

<!--- Results --->
%TestResult%
