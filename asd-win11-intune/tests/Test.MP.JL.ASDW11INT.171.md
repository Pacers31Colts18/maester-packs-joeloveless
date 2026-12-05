#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation EndpointDeviceControl.7.

The test passes when an assigned settings catalog policy for Windows sets **Storage > Removable Disk Deny Write Access** to **Enabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Storage** > **Removable Disk Deny Write Access** and set it to **Enabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Storage#removablediskdenywriteaccess)

<!--- Results --->
%TestResult%
