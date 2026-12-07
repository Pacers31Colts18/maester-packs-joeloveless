#### Description

NCSC Device Security Guidance - Windows 11, recommendation General.3.

The test passes when an assigned settings catalog policy for Windows sets **Windows Hello For Business > Special Characters** to **Allows the use of special characters in PIN.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Windows Hello For Business** > **Special Characters** and set it to **Allows the use of special characters in PIN.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/PassportForWork-csp/)

<!--- Results --->
%TestResult%
