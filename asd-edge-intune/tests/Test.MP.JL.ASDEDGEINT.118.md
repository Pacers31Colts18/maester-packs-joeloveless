#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation GenerativeAI.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Generative AI > Settings for GenAI local foundational model** to **Enabled**, with **Settings for GenAI local foundational model (Device)** set to **Do not download model** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Generative AI** > **Settings for GenAI local foundational model** and set it to **Enabled**, then set **Settings for GenAI local foundational model (Device)** to **Do not download model**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
