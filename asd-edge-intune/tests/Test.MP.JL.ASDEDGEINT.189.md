#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation MicrosoftEdgeUpdate.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge Update > Control updater's communication with the Experimentation and Configuration Service** to **Enabled**, with **Control updater's communication with Experimentation and Configuration Service (Device)** set to **Disable communication with the Experimentation and Configuration Service** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge Update** > **Control updater's communication with the Experimentation and Configuration Service** and set it to **Enabled**, then set **Control updater's communication with Experimentation and Configuration Service (Device)** to **Disable communication with the Experimentation and Configuration Service**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
