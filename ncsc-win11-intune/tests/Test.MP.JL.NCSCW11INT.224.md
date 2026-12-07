#### Description

NCSC Device Security Guidance - Windows 11, recommendation WindowsSecurityExperience.6.

The test passes when an assigned settings catalog policy for Windows sets **Windows Defender Security Center > Disable Account Protection UI** to **(Disable) The users can see the display of the Account protection area in Windows Defender Security Center.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Windows Defender Security Center** > **Disable Account Protection UI** and set it to **(Disable) The users can see the display of the Account protection area in Windows Defender Security Center.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-WindowsDefenderSecurityCenter#disableaccountprotectionui)

<!--- Results --->
%TestResult%
