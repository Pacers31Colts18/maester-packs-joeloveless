#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-005080.

The test passes when assigned macOS custom configuration profiles show that `familyControlsEnabled` in `com.apple.applicationaccess.new` is `true` and `pathBlackList` in `com.apple.applicationaccess.new` includes `/Users/`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `familyControlsEnabled` in `com.apple.applicationaccess.new` to `true`, and include `/Users/` in `pathBlackList` in `com.apple.applicationaccess.new`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
