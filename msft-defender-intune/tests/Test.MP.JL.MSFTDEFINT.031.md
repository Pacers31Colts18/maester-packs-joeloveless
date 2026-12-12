#### Description

Microsoft Defender for Endpoint Security Baseline - v24H1, recommendation OperatingSystemDrives.17.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > BitLocker Drive Encryption > Operating System Drives > Require additional authentication at startup** to **Enabled**, with **Allow BitLocker without a compatible TPM (requires a password or a startup key on a USB flash drive)** set to **False** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **BitLocker Drive Encryption** > **Operating System Drives** > **Require additional authentication at startup** and set it to **Enabled**, then set **Allow BitLocker without a compatible TPM (requires a password or a startup key on a USB flash drive)** to **False**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/bitlocker-csp)

<!--- Results --->
%TestResult%
