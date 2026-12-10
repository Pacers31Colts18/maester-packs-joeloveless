#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-000060.

The test passes when assigned macOS custom configuration profiles show that `minutesUntilFailedLoginReset` in `com.apple.mobiledevice.passwordpolicy` is at least `15`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `minutesUntilFailedLoginReset` in `com.apple.mobiledevice.passwordpolicy` to `15` or more.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
