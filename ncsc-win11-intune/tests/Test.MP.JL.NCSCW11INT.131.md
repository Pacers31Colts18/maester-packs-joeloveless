#### Description

NCSC Device Security Guidance - Windows 11, recommendation General.17.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Network > Network Connections > Prohibit installation and configuration of Network Bridge on your DNS domain network** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Network** > **Network Connections** > **Prohibit installation and configuration of Network Bridge on your DNS domain network** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-connectivity#connectivity-prohibitinstallationandconfigurationofnetworkbridge)

<!--- Results --->
%TestResult%
