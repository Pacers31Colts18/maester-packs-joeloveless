#### Description

NCSC Device Security Guidance - Windows 11, recommendation WindowsSecurityExperience.12.

The test passes when an assigned settings catalog policy for Windows sets **Defender > Configuration Protection (Device) (Preview)** to **Tamper Protection (On)**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Configuration Protection (Device) (Preview)** and set it to **Tamper Protection (On)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/defender-csp#:~:text=Configuration/TamperProtection)

<!--- Results --->
%TestResult%
