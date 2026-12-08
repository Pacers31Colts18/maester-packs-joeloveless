#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation RemoteAccess.3.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > System > Remote Procedure Call > Restrict Unauthenticated RPC clients** to **Enabled**, with **RPC Runtime Unauthenticated Client Restriction to Apply** set to **Authenticated** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **System** > **Remote Procedure Call** > **Restrict Unauthenticated RPC clients** and set it to **Enabled**, then set **RPC Runtime Unauthenticated Client Restriction to Apply** to **Authenticated**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-remoteprocedurecall#remoteprocedurecall-restrictunauthenticatedrpcclients)

<!--- Results --->
%TestResult%
