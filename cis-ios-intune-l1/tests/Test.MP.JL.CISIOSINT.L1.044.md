#### Description

CIS Apple iOS 27 and iPadOS 27 Intune Benchmark, recommendation LockScreenMessage.1 (Level 1).

The test passes when an assigned settings catalog policy for iOS configures **System Configuration > Lock Screen Message > Lock Screen Footnote** with any value.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for iOS.
2. Add **System Configuration** > **Lock Screen Message** > **Lock Screen Footnote** and set it to an appropriate footnote for your organization.
3. Assign the policy to your iOS devices.

<!--- Results --->
%TestResult%
