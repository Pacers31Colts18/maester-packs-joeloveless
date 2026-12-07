#### Description

NCSC Device Security Guidance - Windows 11, recommendation WindowsSecurityExperience.7.

The test passes when an assigned settings catalog policy for Windows sets **Windows Defender Security Center > Disable Clear Tpm Button** to **(Enabled) The security processor troubleshooting page will not show a button to initiate the process to clear the security processor (TPM)**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Windows Defender Security Center** > **Disable Clear Tpm Button** and set it to **(Enabled) The security processor troubleshooting page will not show a button to initiate the process to clear the security processor (TPM)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-WindowsDefenderSecurityCenter#disablecleartpmbutton)

<!--- Results --->
%TestResult%
