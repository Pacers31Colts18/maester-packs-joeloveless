#### Description

Microsoft Defender for Endpoint Security Baseline - v24H1, recommendation OperatingSystemDrives.10.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > BitLocker Drive Encryption > Operating System Drives > Choose how BitLocker-protected operating system drives can be recovered** to **Enabled**, with **Configure user storage of BitLocker recovery information** set to **Allow 48-digit recovery password** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **BitLocker Drive Encryption** > **Operating System Drives** > **Choose how BitLocker-protected operating system drives can be recovered** and set it to **Enabled**, then set **Configure user storage of BitLocker recovery information** to **Allow 48-digit recovery password**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/bitlocker-csp)

<!--- Results --->
%TestResult%
