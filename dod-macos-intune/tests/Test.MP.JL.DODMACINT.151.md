#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-005110.

This test is always skipped: Enrollment state of the device; check it in the Intune device list. Check **MDM enrollment** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **MDM enrollment** to **User Approved** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
