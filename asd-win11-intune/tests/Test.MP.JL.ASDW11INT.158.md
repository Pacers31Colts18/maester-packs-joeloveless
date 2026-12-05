#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation DriveEncryption.18.

This test is always skipped: The Intune settings catalog has no setting for Reset platform validation data after BitLocker recovery, so a test of policy cannot see it; check it on the devices. Check **Reset platform validation data after BitLocker recovery** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Reset platform validation data after BitLocker recovery** to **Enabled** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
