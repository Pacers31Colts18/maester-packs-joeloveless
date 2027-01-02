#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation Extensions.4.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Extensions > Blocklist for extension install types** to **Enabled**, with **Blocklist for extension install types (Device)** set to **command\_line, sideload** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Extensions** > **Blocklist for extension install types** and set it to **Enabled**, then set **Blocklist for extension install types (Device)** to **command\_line, sideload**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
