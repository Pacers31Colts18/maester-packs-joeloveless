#### Description

CIS Apple MacOS 27 Golden Gate Intune Benchmark, recommendation EnergySaver.5 (Level 1).

The test passes when an assigned settings catalog policy for macOS sets **System Configuration > Energy Saver > Destroy FV Key On Standby** to **True**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for macOS.
2. Add **System Configuration** > **Energy Saver** > **Destroy FV Key On Standby** and set it to **True**.
3. Assign the policy to your macOS devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
