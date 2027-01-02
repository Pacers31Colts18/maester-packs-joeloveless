#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.26.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Block access to a list of URLs** to **Enabled**, with **Block access to a list of URLs (Device)** set to **edge://inspect, edge://net-export, edge://tracing** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Block access to a list of URLs** and set it to **Enabled**, then set **Block access to a list of URLs (Device)** to **edge://inspect, edge://net-export, edge://tracing**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
