#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation Printers.4.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Printers > Configure RPC listener settings** to **Enabled**, with **Protocols to allow for incoming RPC connections** set to **RPC over TCP** and **Authentication protocol to use for incoming RPC connections** set to **Negotiate** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Printers** > **Configure RPC listener settings** and set it to **Enabled**, then set **Protocols to allow for incoming RPC connections** to **RPC over TCP** and **Authentication protocol to use for incoming RPC connections** to **Negotiate**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-printers#printers-configurerpclistenerpolicy)

<!--- Results --->
%TestResult%
