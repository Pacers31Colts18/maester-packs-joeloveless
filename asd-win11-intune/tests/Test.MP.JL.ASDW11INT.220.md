#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation PowerManagement.12.

The test passes when an assigned settings catalog policy for Windows sets **Power > Turn Off Hybrid Sleep Plugged In** to **Enabled (hybrid sleep turned off)**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Power** > **Turn Off Hybrid Sleep Plugged In** and set it to **Enabled (hybrid sleep turned off)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Power#turnoffhybridsleeppluggedin)

<!--- Results --->
%TestResult%
