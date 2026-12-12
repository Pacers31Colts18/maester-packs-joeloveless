#### Description

Microsoft Defender for Endpoint Security Baseline - v24H1, recommendation RemovableDataDrives.3.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > BitLocker Drive Encryption > Removable Data Drives > Control use of BitLocker on removable drives** to **Enabled**, with **Allow users to suspend and decrypt BitLocker protection on removable data drives** set to **False** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **BitLocker Drive Encryption** > **Removable Data Drives** > **Control use of BitLocker on removable drives** and set it to **Enabled**, then set **Allow users to suspend and decrypt BitLocker protection on removable data drives** to **False**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/BitLocker-csp/)

<!--- Results --->
%TestResult%
