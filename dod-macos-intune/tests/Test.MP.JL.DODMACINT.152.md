#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-005120.

This test is always skipped: Set by an MDM command, not a configuration profile; check it on the device record. Check **Recovery Lock** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Recovery Lock** to **Enabled** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
