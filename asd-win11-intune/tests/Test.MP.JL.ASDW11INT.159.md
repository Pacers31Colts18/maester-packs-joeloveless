#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation DriveEncryption.19.

This test is always skipped: The Intune settings catalog has no setting for Choose how BitLocker-protected removable drives can be recovered, so a test of policy cannot see it; check it on the devices. Check **Choose how BitLocker-protected removable drives can be recovered** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Choose how BitLocker-protected removable drives can be recovered** to **Enabled** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
