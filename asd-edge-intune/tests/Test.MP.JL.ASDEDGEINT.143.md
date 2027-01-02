#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.92.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Restrict exposure of local IP address by WebRTC** to **Enabled**, with **Restrict exposure of localhost IP address by WebRTC (Device)** set to **Allow public interface over http default route, or use TCP unless proxy server supports UDP (neither exposes the local IP address)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Restrict exposure of local IP address by WebRTC** and set it to **Enabled**, then set **Restrict exposure of localhost IP address by WebRTC (Device)** to **Allow public interface over http default route, or use TCP unless proxy server supports UDP (neither exposes the local IP address)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
