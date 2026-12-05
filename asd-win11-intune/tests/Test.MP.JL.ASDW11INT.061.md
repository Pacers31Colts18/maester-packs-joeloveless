#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation SecureBoot.1.

This test is always skipped: Secure Boot is set in the UEFI, not by an Intune setting; check it on the devices. Check **Secure Boot** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Secure Boot** to **Enabled in the UEFI** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
