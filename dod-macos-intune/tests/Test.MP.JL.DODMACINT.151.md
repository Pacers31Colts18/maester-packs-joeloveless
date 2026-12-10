#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-005110.

This test is always skipped: Enrollment state of the device; check it in the Intune device list. Check **MDM enrollment** on the devices.

#### Remediation action

1. Enroll the Mac in device management with user approval (User Approved MDM).
2. Check on the device with `profiles status -type enrollment`.

<!--- Results --->
%TestResult%
