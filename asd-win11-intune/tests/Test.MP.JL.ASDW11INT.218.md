#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation PowerManagement.10.

The test passes when an assigned settings catalog policy for Windows sets **Power > Unattended Sleep Timeout Plugged In** to **0**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Power** > **Unattended Sleep Timeout Plugged In** and set it to **0**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Power#unattendedsleeptimeoutpluggedin)

<!--- Results --->
%TestResult%
