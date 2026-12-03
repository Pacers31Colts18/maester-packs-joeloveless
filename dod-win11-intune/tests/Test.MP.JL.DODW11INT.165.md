#### Description

DoD Windows 11 STIG, recommendation WN11-UR-000090.

The test passes when an assigned settings catalog policy for Windows sets **User Rights > Deny Remote Desktop Services Log On** to a list that includes **Guests**, and no other assigned policy sets it to something else. When it passes but no passing policy also sets a value matching `^(?!ADD YOUR\b).*\bEnterprise Admins$|-519$`, `^(?!ADD YOUR\b).*\bDomain Admins$|-512$`, `^Local account$|^\*?S-1-5-113$`, the result is Investigate: Only domain-joined devices need these: Entra-joined devices have no domain admin groups. On domain-joined devices, add them to the policy (Privileged Access Workstations that manage Active Directory leave out the admin groups).

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **User Rights** > **Deny Remote Desktop Services Log On** and set it to a list that includes **Guests**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-UserRights#denyremotedesktopserviceslogon)

<!--- Results --->
%TestResult%
