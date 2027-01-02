#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.31.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Browser sign-in settings** to **Enabled**, with **Browser sign-in settings (Device)** set to **Enable browser sign-in or Force users to sign-in to use the browser** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Browser sign-in settings** and set it to **Enabled**, then set **Browser sign-in settings (Device)** to **Enable browser sign-in or Force users to sign-in to use the browser**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
