#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-000022.

The test passes when assigned macOS custom configuration profiles show that `maxFailedAttempts` in `com.apple.mobiledevice.passwordpolicy` matches `^[1-3]$`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `maxFailedAttempts` in `com.apple.mobiledevice.passwordpolicy` to a value matching `^[1-3]$`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
