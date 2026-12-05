#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation SessionLocking.9.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Control Panel > Personalization > Screen saver timeout (User)** to **Enabled**, with **Seconds: (User)** set to **900 or fewer, but not 0** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Control Panel** > **Personalization** > **Screen saver timeout (User)** and set it to **Enabled**, then set **Seconds: (User)** to **900 or fewer, but not 0**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-admx-controlpaneldisplay#admx-controlpaneldisplay-cpl-personalization-screensavertimeout)

<!--- Results --->
%TestResult%
