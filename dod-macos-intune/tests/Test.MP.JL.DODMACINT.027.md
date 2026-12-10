#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-000130.

This test is always skipped: Set on the Mac by a script or terminal command, not by a configuration profile; the pack reads only Intune custom profiles. Check **SSH server unused connection timeout** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **SSH server unused connection timeout** to **900** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
