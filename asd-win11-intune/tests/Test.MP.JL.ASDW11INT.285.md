#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation SessionLocking.6.

The test passes when an assigned settings catalog policy for Windows sets **Local Policies Security Options > Interactive Logon Machine Inactivity Limit** to **900 seconds or fewer, but not 0**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Local Policies Security Options** > **Interactive Logon Machine Inactivity Limit** and set it to **900 seconds or fewer, but not 0**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-LocalPoliciesSecurityOptions#interactivelogon_machineinactivitylimit)

<!--- Results --->
%TestResult%
