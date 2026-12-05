#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation PowerManagement.5.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > System > Power Management > Sleep Settings > Specify the system hibernate timeout (on battery)** to **Enabled**, with **System Hibernate Timeout (seconds)** set to **0** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **System** > **Power Management** > **Sleep Settings** > **Specify the system hibernate timeout (on battery)** and set it to **Enabled**, then set **System Hibernate Timeout (seconds)** to **0**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-power#power-hibernatetimeoutonbattery)

<!--- Results --->
%TestResult%
