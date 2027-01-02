#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.109.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge Update > Applications > Microsoft Edge > Let users update on metered connections** to **Enabled**, with **Metered Updates Policy (Device)** set to **Metered Updates Allowed** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge Update** > **Applications** > **Microsoft Edge** > **Let users update on metered connections** and set it to **Enabled**, then set **Metered Updates Policy (Device)** to **Metered Updates Allowed**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
