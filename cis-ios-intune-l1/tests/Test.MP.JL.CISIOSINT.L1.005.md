#### Description

CIS Apple iOS 27 and iPadOS 27 Intune Benchmark, recommendation Passcode.5 (Level 1).

The test passes when an assigned settings catalog policy for iOS sets **Declarative Device Management (DDM) > Passcode > Require Passcode on Device** to **True**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for iOS.
2. Add **Declarative Device Management (DDM)** > **Passcode** > **Require Passcode on Device** and set it to **True**.
3. Assign the policy to your iOS devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
