#### Description

DoD Microsoft Defender Antivirus STIG, recommendation SecurityIntelligenceUpdates.2.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Microsoft Defender Antivirus > Security Intelligence Updates > Define the number of days before spyware security intelligence is considered out of date** to **Enabled**, with **Define the number of days before spyware security intelligence is considered out of date** set to **7** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Microsoft Defender Antivirus** > **Security Intelligence Updates** > **Define the number of days before spyware security intelligence is considered out of date** and set it to **Enabled**, then set **Define the number of days before spyware security intelligence is considered out of date** to **7**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-admx-microsoftdefenderantivirus#admx-microsoftdefenderantivirus-signatureupdate-assignaturedue)

<!--- Results --->
%TestResult%
