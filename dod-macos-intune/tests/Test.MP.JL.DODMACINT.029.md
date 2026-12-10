#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-000160.

The test passes when assigned macOS custom configuration profiles show that `com.apple.autologout.AutoLogOutDelay` in `.GlobalPreferences` is `86400`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `com.apple.autologout.AutoLogOutDelay` in `.GlobalPreferences` to `86400`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
