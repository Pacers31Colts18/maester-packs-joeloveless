#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation Extensions.11.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Extensions > Control Manifest v2 extension availability** to **Enabled**, with **Control Manifest v2 extension availability (Device)** set to **Manifest v2 is enabled for forced extensions only or Manifest v2 is disabled** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Extensions** > **Control Manifest v2 extension availability** and set it to **Enabled**, then set **Control Manifest v2 extension availability (Device)** to **Manifest v2 is enabled for forced extensions only or Manifest v2 is disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
