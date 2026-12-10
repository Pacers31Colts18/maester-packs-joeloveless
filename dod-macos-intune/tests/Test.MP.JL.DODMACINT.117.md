#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-003008.

The test passes when assigned macOS custom configuration profiles show that `maxPINAgeInDays` in `com.apple.mobiledevice.passwordpolicy` matches `^([1-9][0-9]?|1[0-7][0-9]|180)$`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `maxPINAgeInDays` in `com.apple.mobiledevice.passwordpolicy` to a number from 1 to 180.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
