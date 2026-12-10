#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-002053.

The test passes when assigned macOS custom configuration profiles show that `DisabledSystemSettings` in `com.apple.systempreferences` includes `com.apple.Siri-Settings.extension`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: include `com.apple.Siri-Settings.extension` in `DisabledSystemSettings` in `com.apple.systempreferences`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
