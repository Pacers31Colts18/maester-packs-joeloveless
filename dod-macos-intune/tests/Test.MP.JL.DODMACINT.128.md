#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-003070.

This test is always skipped: Set by a local password policy or a directory service, not by a configuration profile; the pack reads only Intune custom profiles. Check **Minimum password age** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Minimum password age** to **24 hours** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
