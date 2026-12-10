#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-003001.

This test is always skipped: Needs a review of the certificates on the device against the approved list. Check **System keychain certificates** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **System keychain certificates** to **from approved authorities** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
