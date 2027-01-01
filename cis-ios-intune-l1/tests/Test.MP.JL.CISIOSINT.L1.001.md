#### Description

CIS Apple iOS 27 and iPadOS 27 Intune Benchmark, recommendation Passcode.1 (Level 1).

The test passes when an assigned settings catalog policy for iOS sets **Declarative Device Management (DDM) > Passcode > Automatic Device Lock** to **2 minutes or fewer**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for iOS.
2. Add **Declarative Device Management (DDM)** > **Passcode** > **Automatic Device Lock** and set it to **2 minutes or fewer**.
3. Assign the policy to your iOS devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
