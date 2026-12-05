#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation AttackSurfaceReduction.1.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > Microsoft Defender Antivirus > Microsoft Defender Exploit Guard > Attack Surface Reduction > Configure Attack Surface Reduction rules** to **Enabled**, with **Name** set to **the 16 ASD rule GUIDs** and **Value** set to **1 (Block)** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **Microsoft Defender Antivirus** > **Microsoft Defender Exploit Guard** > **Attack Surface Reduction** > **Configure Attack Surface Reduction rules** and set it to **Enabled**, then set **Name** to **the 16 ASD rule GUIDs** and **Value** to **1 (Block)**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-admx-microsoftdefenderantivirus#admx-microsoftdefenderantivirus-exploitguard-asr-rules)

<!--- Results --->
%TestResult%
