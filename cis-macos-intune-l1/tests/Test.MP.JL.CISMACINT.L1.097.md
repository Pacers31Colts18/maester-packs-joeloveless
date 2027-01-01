#### Description

CIS Apple MacOS 27 Golden Gate Intune Benchmark, recommendation Screensaver.2 (Level 1).

The test passes when an assigned settings catalog policy for macOS sets **System Configuration > Screensaver > Module Name** to **Ask For Password Module Name**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for macOS.
2. Add **System Configuration** > **Screensaver** > **Module Name** and set it to **Ask For Password Module Name**.
3. Assign the policy to your macOS devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
