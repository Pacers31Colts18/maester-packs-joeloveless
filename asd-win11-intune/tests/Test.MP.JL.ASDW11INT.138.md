#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation DirectMemoryAccess.1.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > System > Device Installation > Device Installation Restrictions > Prevent installation of devices that match any of these device IDs** to **Enabled**, with **Also apply to matching devices that are already installed.** set to **True** and **Prevented device IDs** set to **PCI\\CC\_0C0010, PCI\\CC\_0C0A** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **System** > **Device Installation** > **Device Installation Restrictions** > **Prevent installation of devices that match any of these device IDs** and set it to **Enabled**, then set **Also apply to matching devices that are already installed.** to **True** and **Prevented device IDs** to **PCI\\CC\_0C0010, PCI\\CC\_0C0A**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-deviceinstallation)

<!--- Results --->
%TestResult%
