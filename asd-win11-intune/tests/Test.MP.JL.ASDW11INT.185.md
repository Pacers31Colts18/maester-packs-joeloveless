#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation InstallingApplications.5.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft App Store > MSI Always Install With Elevated Privileges (User)** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft App Store** > **MSI Always Install With Elevated Privileges (User)** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-ApplicationManagement#msialwaysinstallwithelevatedprivileges)

<!--- Results --->
%TestResult%
