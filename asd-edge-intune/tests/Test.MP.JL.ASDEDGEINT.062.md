#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.58.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Control where developer tools can be used** to **Enabled**, with **Control where developer tools can be used (Device)** set to **Don't allow using the developer tools** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Control where developer tools can be used** and set it to **Enabled**, then set **Control where developer tools can be used (Device)** to **Don't allow using the developer tools**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
