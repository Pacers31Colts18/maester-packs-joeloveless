#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation LocalAdministratorAccounts.5.3.

The test passes when an assigned settings catalog policy for Windows sets **LAPS > Password Age Days** to **365** or less, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **LAPS** > **Password Age Days** and set it to **365** or less.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/LAPS-csp/)

<!--- Results --->
%TestResult%
