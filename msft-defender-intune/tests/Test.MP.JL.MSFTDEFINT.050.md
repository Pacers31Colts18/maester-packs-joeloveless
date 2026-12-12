#### Description

Microsoft Defender for Endpoint Security Baseline - v24H1, recommendation BitLocker.2.

The test passes when an assigned settings catalog policy for Windows sets **BitLocker > Configure Recovery Password Rotation** to **Refresh on for both Entra ID-joined and hybrid-joined devices**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **BitLocker** > **Configure Recovery Password Rotation** and set it to **Refresh on for both Entra ID-joined and hybrid-joined devices**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/BitLocker-csp/)

<!--- Results --->
%TestResult%
