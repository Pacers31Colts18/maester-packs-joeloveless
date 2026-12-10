#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-000012.

This test is always skipped: Set by a local password policy or a directory service, not by a configuration profile; the pack reads only Intune custom profiles. Check **Temporary and emergency account removal** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Temporary and emergency account removal** to **within 72 hours** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
