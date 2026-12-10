#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-002180.

The test passes when assigned macOS custom configuration profiles show that `allowFindMyDevice` in `com.apple.applicationaccess` is `false` and `allowFindMyFriends` in `com.apple.applicationaccess` is `false` and `DisableFMMiCloudSetting` in `com.apple.icloud.managed` is `true`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `allowFindMyDevice` in `com.apple.applicationaccess` to `false`, and set `allowFindMyFriends` in `com.apple.applicationaccess` to `false`, and set `DisableFMMiCloudSetting` in `com.apple.icloud.managed` to `true`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
