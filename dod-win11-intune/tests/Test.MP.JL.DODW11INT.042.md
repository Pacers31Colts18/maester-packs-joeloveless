#### Description

DoD Windows 11 STIG, recommendation WN11-AU-000500.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Event Log Service > Application > Specify the maximum log file size (KB)** to **Enabled**, with **Application log maximum size (KB)** set to **32,768 or more** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Event Log Service** > **Application** > **Specify the maximum log file size (KB)** and set it to **Enabled**, then set **Application log maximum size (KB)** to **32,768 or more**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-eventlogservice#eventlogservice-specifymaximumfilesizeapplicationlog)

<!--- Results --->
%TestResult%
