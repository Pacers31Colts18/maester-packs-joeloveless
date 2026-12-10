#### Description

DoD Apple macOS 27 STIG, recommendation APPL-27-003060.

The test passes when assigned macOS custom configuration profiles show that `customRegex/passwordContentRegex` in `com.apple.mobiledevice.passwordpolicy` matches `(?-i)^(?=.*\(\?=\.\*\[A-Z\]\))(?=.*\(\?=\.\*\[a-z\]\))`, and no other assigned profile sets otherwise.

#### Remediation action

1. Create or edit a `.mobileconfig` file: in `com.apple.mobiledevice.passwordpolicy`, set `passwordContentRegex` under `customRegex` to
   `^(?=.*[A-Z])(?=.*[a-z]).*$`.
2. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration**, create a macOS
   profile from **Templates** > **Custom** and upload the file.
3. Assign the profile to your devices, and remove any other assigned profile that sets otherwise.

<!--- Results --->
%TestResult%
