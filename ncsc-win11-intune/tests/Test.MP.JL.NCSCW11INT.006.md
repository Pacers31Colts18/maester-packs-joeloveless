#### Description

NCSC Device Security Guidance - Windows 11, recommendation ApplicationControl.2.

The test passes when an assigned settings catalog policy for Windows sets **App Control for Business > Configuration settings format** to **Use built-in controls**, with **Enable App Control for Business policy to trust Windows components and Store apps** set to **Enforce** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **App Control for Business** > **Configuration settings format** and set it to **Use built-in controls**, then set **Enable App Control for Business policy to trust Windows components and Store apps** to **Enforce**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/applicationcontrol-csp)

<!--- Results --->
%TestResult%
