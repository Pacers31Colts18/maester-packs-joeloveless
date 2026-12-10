#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-005070.

This test is always skipped: A device security state set in Recovery mode, not by a configuration profile; check it on the device. Check **Authenticated Root** on the devices.

#### Remediation action

1. Start the Mac in Recovery mode and open **Terminal** from the **Utilities** menu.
2. Run `/usr/bin/csrutil authenticated-root enable` and restart.

<!--- Results --->
%TestResult%
