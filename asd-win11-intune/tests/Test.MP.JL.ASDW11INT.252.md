#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation RemoteDesktopServices.14.

The test passes when an assigned settings catalog policy for Windows sets **User Rights > Deny Remote Desktop Services Log On** to a list that includes **BUILTIN\\Administrators, NT AUTHORITY\\Local account**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **User Rights** > **Deny Remote Desktop Services Log On** and set it to a list that includes **BUILTIN\\Administrators, NT AUTHORITY\\Local account**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-UserRights#denyremotedesktopserviceslogon)

<!--- Results --->
%TestResult%
