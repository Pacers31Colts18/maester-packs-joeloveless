#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation DirectMemoryAccess.2.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > System > Device Installation > Device Installation Restrictions > Prevent installation of devices using drivers that match these device setup classes** to **Enabled**, with **Also apply to matching devices that are already installed.** set to **True** and **Prevented Classes** set to **{d48179be-ec20-11d1-b6b8-00c04fa372a7}** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **System** > **Device Installation** > **Device Installation Restrictions** > **Prevent installation of devices using drivers that match these device setup classes** and set it to **Enabled**, then set **Also apply to matching devices that are already installed.** to **True** and **Prevented Classes** to **{d48179be-ec20-11d1-b6b8-00c04fa372a7}**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-deviceinstallation)

<!--- Results --->
%TestResult%
