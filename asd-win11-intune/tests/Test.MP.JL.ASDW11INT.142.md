#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation DriveEncryption.2.

This test is always skipped: The Intune settings catalog has no setting for Disable new DMA devices when this computer is locked, so a test of policy cannot see it; check it on the devices. Check **Disable new DMA devices when this computer is locked** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Disable new DMA devices when this computer is locked** to **Enabled** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
