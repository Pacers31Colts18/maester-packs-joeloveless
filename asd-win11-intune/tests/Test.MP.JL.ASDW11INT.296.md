#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation UserRightsPolicies.1.

The test passes when an assigned settings catalog policy for Windows sets **User Rights > Access Credential Manager As Trusted Caller** to **No one (blank)**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **User Rights** > **Access Credential Manager As Trusted Caller** and set it to **No one (blank)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-UserRights#accesscredentialmanagerastrustedcaller)

<!--- Results --->
%TestResult%
