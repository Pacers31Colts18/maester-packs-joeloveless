#### Description

CIS Apple MacOS 27 Golden Gate Intune Benchmark, recommendation SoftwareUpdateEnforceLatest.3 (Level 1).

The test passes when an assigned settings catalog policy for macOS sets **Declarative Device Management (DDM) > Software Update Enforce Latest > Enforce Latest Software Update Version** to **True**, with **Install Time** set to **02:00** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for macOS.
2. Add **Declarative Device Management (DDM)** > **Software Update Enforce Latest** > **Enforce Latest Software Update Version** and set it to **True**, then set **Install Time** to **02:00**.
3. Assign the policy to your macOS devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
