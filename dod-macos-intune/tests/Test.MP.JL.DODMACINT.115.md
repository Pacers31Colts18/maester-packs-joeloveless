#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-003001.

This test is always skipped: Needs a review of the certificates on the device against the approved list. Check **System keychain certificates** on the devices.

#### Remediation action

1. Get the approved certificates from your certificate authority.
2. Install them in the System keychain, for example with a certificate profile in Intune.
3. Check the System keychain on a device against the approved list.

<!--- Results --->
%TestResult%
