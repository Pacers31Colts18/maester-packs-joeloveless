#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdge.88.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Notify a user that a browser restart is recommended or required for pending updates** to **Enabled**, with **Notify a user that a browser restart is recommended or required for pending updates (Device)** set to **Required - Show a recurring prompt to the user indicating that a restart is required** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Notify a user that a browser restart is recommended or required for pending updates** and set it to **Enabled**, then set **Notify a user that a browser restart is recommended or required for pending updates (Device)** to **Required - Show a recurring prompt to the user indicating that a restart is required**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
