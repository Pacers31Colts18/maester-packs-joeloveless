#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-001060.

The test passes when assigned macOS custom configuration profiles show that `checkCertificateTrust` in `com.apple.security.smartcard` is `2`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `checkCertificateTrust` in `com.apple.security.smartcard` to `2`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
