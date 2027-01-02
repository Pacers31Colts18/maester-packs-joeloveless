#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.56.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Control the mode of DNS-over-HTTPS** to **Enabled**, with **Control the mode of DNS-over-HTTPS (Device)** set to **Disable DNS-over-HTTPS** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Control the mode of DNS-over-HTTPS** and set it to **Enabled**, then set **Control the mode of DNS-over-HTTPS (Device)** to **Disable DNS-over-HTTPS**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
