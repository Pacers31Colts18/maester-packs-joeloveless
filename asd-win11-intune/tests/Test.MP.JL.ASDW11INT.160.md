#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation DriveEncryption.20.

This test is always skipped: The Intune settings catalog has no setting for Configure use of passwords for removable data drives, so a test of policy cannot see it; check it on the devices. Check **Configure use of passwords for removable data drives** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Configure use of passwords for removable data drives** to **Enabled: require password, require complexity, minimum length 15** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
