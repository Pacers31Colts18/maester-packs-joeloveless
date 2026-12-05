#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation DriveEncryption.12.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > BitLocker Drive Encryption > Operating System Drives > Choose how BitLocker-protected operating system drives can be recovered** to **Enabled**, with **Allow data recovery agent** set to **True** and **Configure user storage of BitLocker recovery information** set to **Allow 48-digit recovery password** and **OSRecoveryKeyUsageDropDown\_Name** set to **Allow 256-bit recovery key** and **Omit recovery options from the BitLocker setup wizard** set to **True** and **Save BitLocker recovery information to AD DS for operating system drives** set to **True** and **Do not enable BitLocker until recovery information is stored to AD DS for operating system drives** set to **True** and **Configure storage of BitLocker recovery information to AD DS** set to **Store recovery passwords and key packages** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **BitLocker Drive Encryption** > **Operating System Drives** > **Choose how BitLocker-protected operating system drives can be recovered** and set it to **Enabled**, then set **Allow data recovery agent** to **True** and **Configure user storage of BitLocker recovery information** to **Allow 48-digit recovery password** and **OSRecoveryKeyUsageDropDown\_Name** to **Allow 256-bit recovery key** and **Omit recovery options from the BitLocker setup wizard** to **True** and **Save BitLocker recovery information to AD DS for operating system drives** to **True** and **Do not enable BitLocker until recovery information is stored to AD DS for operating system drives** to **True** and **Configure storage of BitLocker recovery information to AD DS** to **Store recovery passwords and key packages**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/bitlocker-csp)

<!--- Results --->
%TestResult%
