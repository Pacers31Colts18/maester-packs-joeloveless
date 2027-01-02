#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation Extensions.13.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Extensions > Control the availability of developer mode on extensions page** to **Enabled**, with **Control the availability of developer mode on extensions page (Device)** set to **Do not allow the usage of developer mode on extensions page** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Extensions** > **Control the availability of developer mode on extensions page** and set it to **Enabled**, then set **Control the availability of developer mode on extensions page (Device)** to **Do not allow the usage of developer mode on extensions page**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
