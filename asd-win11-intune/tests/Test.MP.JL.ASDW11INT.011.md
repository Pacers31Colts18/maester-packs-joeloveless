#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation CredentialProtection.4.7.

This test is always skipped: The Intune settings catalog has no setting for Kernel-mode Hardware-enforced Stack Protection, so a test of policy cannot see it; check it on the devices. Check **Turn On Virtualization Based Security: Kernel-mode Hardware-enforced Stack Protection** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Turn On Virtualization Based Security: Kernel-mode Hardware-enforced Stack Protection** to **Enabled in enforcement mode** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
