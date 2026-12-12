#### Description

Microsoft Defender for Endpoint Security Baseline - v24H1, recommendation Firewall.34.

The test passes when an assigned settings catalog policy for Windows sets **Firewall > Preshared Key Encoding** to **UTF8**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Firewall** > **Preshared Key Encoding** and set it to **UTF8**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/Firewall-csp/)

<!--- Results --->
%TestResult%
