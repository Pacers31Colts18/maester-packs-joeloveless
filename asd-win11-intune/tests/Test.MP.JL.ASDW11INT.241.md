#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation RemoteDesktopServices.3.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Remote Desktop Services > Remote Desktop Connection Client > Configure server authentication for client** to **Enabled**, with **Authentication setting** set to **Do not connect if authentication fails** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Remote Desktop Services** > **Remote Desktop Connection Client** > **Configure server authentication for client** and set it to **Enabled**, then set **Authentication setting** to **Do not connect if authentication fails**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-admx-terminalserver#admx-terminalserver-ts-server-auth)

<!--- Results --->
%TestResult%
