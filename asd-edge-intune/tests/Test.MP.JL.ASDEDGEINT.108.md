#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation Extensions.9.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Extensions > Configure extension management settings** to **Enabled**, with **Configure extension management settings (Device)** set to **any value** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Extensions** > **Configure extension management settings** and set it to **Enabled**, then set **Configure extension management settings (Device)** to **any value**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
