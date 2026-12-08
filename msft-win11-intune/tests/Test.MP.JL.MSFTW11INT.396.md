#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation WindowsFirewall.21.

The test passes when an assigned settings catalog policy for Windows sets **Firewall > Enable Public Network Firewall** to **True**, with **Default Inbound Action for Public Profile** set to **Block** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Firewall** > **Enable Public Network Firewall** and set it to **True**, then set **Default Inbound Action for Public Profile** to **Block**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/firewall-csp)

<!--- Results --->
%TestResult%
