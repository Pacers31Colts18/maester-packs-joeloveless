#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-005120.

This test is always skipped: Set by an MDM command, not a configuration profile; check it on the device record. Check **Recovery Lock** on the devices.

#### Remediation action

1. Set a Recovery Lock password from your device management service (the SetRecoveryLock MDM command).
2. Check that the device reports Recovery Lock as enabled.

<!--- Results --->
%TestResult%
