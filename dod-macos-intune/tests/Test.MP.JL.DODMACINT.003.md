#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-000003.

The test passes when assigned macOS custom configuration profiles show that `askForPasswordDelay` in `com.apple.screensaver` is at most `5`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `askForPasswordDelay` in `com.apple.screensaver` to `5` or less.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
