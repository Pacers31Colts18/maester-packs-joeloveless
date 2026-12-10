#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-003014.

This test is always skipped: Set on the Mac by a script or terminal command, not by a configuration profile; the pack reads only Intune custom profiles. Check **Password hints stored on user accounts** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Password hints stored on user accounts** to **None** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
