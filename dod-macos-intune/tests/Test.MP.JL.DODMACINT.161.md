#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-006000.

This test is always skipped: Needs the OS version of each device; the pack reads policy configuration, not device state. Check **macOS version** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **macOS version** to **Supported by Apple** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
