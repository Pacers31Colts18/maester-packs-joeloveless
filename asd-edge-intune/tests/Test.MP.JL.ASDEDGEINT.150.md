#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.96.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Send required and optional diagnostic data about browser usage (Currently Unavailable)** to **Enabled**, with **Send required and optional diagnostic data about browser usage (Device) (Currently Unavailable)** set to **Off (Not recommended)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Send required and optional diagnostic data about browser usage (Currently Unavailable)** and set it to **Enabled**, then set **Send required and optional diagnostic data about browser usage (Device) (Currently Unavailable)** to **Off (Not recommended)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
