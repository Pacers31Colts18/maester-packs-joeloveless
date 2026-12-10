#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-002060.

The test passes when assigned macOS custom configuration profiles show that `AllowIdentifiedDevelopers` in `com.apple.systempolicy.control` is `true` and `EnableAssessment` in `com.apple.systempolicy.control` is `true`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `AllowIdentifiedDevelopers` in `com.apple.systempolicy.control` to `true`, and set `EnableAssessment` in `com.apple.systempolicy.control` to `true`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
