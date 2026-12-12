#### Description

Microsoft Defender for Endpoint Security Baseline - v24H1, recommendation Firewall.18.

The test passes when an assigned settings catalog policy for Windows sets **Firewall > Enable Private Network Firewall** to **True**, with **Disable Stealth Mode Ipsec Secured Packet Exemption** set to **True** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Firewall** > **Enable Private Network Firewall** and set it to **True**, then set **Disable Stealth Mode Ipsec Secured Packet Exemption** to **True**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/firewall-csp)

<!--- Results --->
%TestResult%
