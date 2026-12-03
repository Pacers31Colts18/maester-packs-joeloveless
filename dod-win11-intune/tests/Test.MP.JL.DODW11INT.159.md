#### Description

DoD Windows 11 STIG, recommendation WN11-UR-000050.

The test passes when an assigned settings catalog policy for Windows sets **User Rights > Create Global Objects** to **Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **User Rights** > **Create Global Objects** and set it to **Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-UserRights#createglobalobjects)

<!--- Results --->
%TestResult%
