#### Description

NCSC Device Security Guidance - Windows 11, recommendation WindowsSecurityExperience.11.

The test passes when an assigned settings catalog policy for Windows sets **Windows Defender Security Center > Disable Tpm Firmware Update Warning** to **(Disable or Not configured) A warning will be displayed if the firmware of the security processor (TPM) should be updated for TPMs that have a vulnerability.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Windows Defender Security Center** > **Disable Tpm Firmware Update Warning** and set it to **(Disable or Not configured) A warning will be displayed if the firmware of the security processor (TPM) should be updated for TPMs that have a vulnerability.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-WindowsDefenderSecurityCenter#disabletpmfirmwareupdatewarning)

<!--- Results --->
%TestResult%
