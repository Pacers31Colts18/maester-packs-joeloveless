#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation Extensions.7.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Extensions > Configure allowed extension types** to **Enabled**, with **Types of extensions/apps that are allowed to be installed (Device)** set to **only extension or theme types** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Extensions** > **Configure allowed extension types** and set it to **Enabled**, then set **Types of extensions/apps that are allowed to be installed (Device)** to **only extension or theme types**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
