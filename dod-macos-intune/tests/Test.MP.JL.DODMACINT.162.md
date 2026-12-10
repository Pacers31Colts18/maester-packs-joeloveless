#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-999999.

This test is always skipped: Needs the update state of each device; the pack reads policy configuration, not device state. Check **Security updates** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Security updates** to **installed within 30 days** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
