#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation MicrosoftDefenderAntivirus.1.

The test passes when an assigned settings catalog policy for Windows sets **Defender > Allow Archive Scanning** to **Allowed. Scans the archive files.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Allow Archive Scanning** and set it to **Allowed. Scans the archive files.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-defender)

<!--- Results --->
%TestResult%
