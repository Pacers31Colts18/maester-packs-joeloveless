#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-002024.

The test passes when assigned macOS custom configuration profiles show that `Search Queries Data Sharing Status` in `com.apple.assistant.support` is `2`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `Search Queries Data Sharing Status` in `com.apple.assistant.support` to `2`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
