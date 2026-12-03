#### Description

A PIN before Windows starts means a lost or stolen device's drive can't be unlocked by the TPM alone. This test accepts only **Require startup PIN with TPM**. The STIG also accepts **Require startup key and PIN with TPM**, a separate option this test doesn't check: if your devices use a startup key and PIN, review this result by hand.

DoD Windows 11 STIG, recommendation WN11-00-000031.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > BitLocker Drive Encryption > Operating System Drives > Require additional authentication at startup** to **Enabled**, with **Configure TPM startup PIN** set to **Require startup PIN with TPM** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **BitLocker Drive Encryption** > **Operating System Drives** > **Require additional authentication at startup** and set it to **Enabled**, then set **Configure TPM startup PIN** to **Require startup PIN with TPM**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/bitlocker-csp)

<!--- Results --->
%TestResult%
