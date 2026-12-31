#### Description

CIS Intune for Microsoft Defender Antivirus Benchmark, recommendation Defender.3 (Level 1).

The test passes when an assigned settings catalog policy for Windows sets **Defender > Allow Cloud Protection** to **Allowed. Turns on Cloud Protection.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Allow Cloud Protection** and set it to **Allowed. Turns on Cloud Protection.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-defender)

<!--- Results --->
%TestResult%
