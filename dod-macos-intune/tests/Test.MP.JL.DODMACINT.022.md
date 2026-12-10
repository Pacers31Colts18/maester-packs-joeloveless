#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-000070.

The test passes when assigned macOS custom configuration profiles show that `idleTime` in `com.apple.screensaver` matches `^([1-9][0-9]?|[1-8][0-9]{2}|900)$`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `idleTime` in `com.apple.screensaver` to a value matching `^([1-9][0-9]?|[1-8][0-9]{2}|900)$`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
