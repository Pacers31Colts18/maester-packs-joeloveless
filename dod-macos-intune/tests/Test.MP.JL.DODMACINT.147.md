#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-005070.

This test is always skipped: A device security state set in Recovery mode, not by a configuration profile; check it on the device. Check **Authenticated Root** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Authenticated Root** to **Enabled** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
