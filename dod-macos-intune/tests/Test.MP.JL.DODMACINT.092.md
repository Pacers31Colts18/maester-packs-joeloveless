#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-002063.

The test passes when assigned macOS custom configuration profiles show that `DisableGuestAccount` in `com.apple.MCX` is `true` and `EnableGuestAccount` in `com.apple.MCX` is `false`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: set `DisableGuestAccount` in `com.apple.MCX` to `true`, and set `EnableGuestAccount` in `com.apple.MCX` to `false`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
