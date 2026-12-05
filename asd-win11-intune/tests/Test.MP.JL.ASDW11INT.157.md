#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation DriveEncryption.17.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > BitLocker Drive Encryption > Operating System Drives > Require additional authentication at startup** to **Enabled**, with **Configure TPM startup key** set to **Allow startup key with TPM** and **Configure TPM startup PIN** set to **Allow startup PIN with TPM** and **Configure TPM startup key and PIN** set to **Allow startup key and PIN with TPM** and **Configure TPM startup** set to **Do not allow TPM** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **BitLocker Drive Encryption** > **Operating System Drives** > **Require additional authentication at startup** and set it to **Enabled**, then set **Configure TPM startup key** to **Allow startup key with TPM** and **Configure TPM startup PIN** to **Allow startup PIN with TPM** and **Configure TPM startup key and PIN** to **Allow startup key and PIN with TPM** and **Configure TPM startup** to **Do not allow TPM**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/bitlocker-csp)

<!--- Results --->
%TestResult%
