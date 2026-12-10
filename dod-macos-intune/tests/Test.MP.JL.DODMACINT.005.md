#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-000007.

The test passes when assigned macOS custom configuration profiles show that `wvous-bl-corner` in `com.apple.dock` is `0` and `wvous-br-corner` in `com.apple.dock` is `0` and `wvous-tl-corner` in `com.apple.dock` is `0` and `wvous-tr-corner` in `com.apple.dock` is `0`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `wvous-bl-corner` in `com.apple.dock` to `0`, and set `wvous-br-corner` in `com.apple.dock` to `0`, and set `wvous-tl-corner` in `com.apple.dock` to `0`, and set `wvous-tr-corner` in `com.apple.dock` to `0`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
