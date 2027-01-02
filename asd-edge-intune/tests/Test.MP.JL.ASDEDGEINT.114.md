#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation Extensions.15.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Extensions > Control which extensions are installed silently** to **Enabled**, with **Extension/App IDs and update URLs to be silently installed (Device)** set to **any value** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Extensions** > **Control which extensions are installed silently** and set it to **Enabled**, then set **Extension/App IDs and update URLs to be silently installed (Device)** to **any value**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
