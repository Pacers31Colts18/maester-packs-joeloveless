#### Description

CIS Apple MacOS 27 Golden Gate Intune Benchmark, recommendation Passcode.4 (Level 1).

The test passes when an assigned settings catalog policy for macOS sets **Declarative Device Management (DDM) > Passcode > Regex** to **(?i)^(?!.\*(password|cis|example)).\***, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for macOS.
2. Add **Declarative Device Management (DDM)** > **Passcode** > **Regex** and set it to **(?i)^(?!.\*(password|cis|example)).\***.
3. Assign the policy to your macOS devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
