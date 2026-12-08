#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation AttackSurfaceReductionRules.7.

The test passes when an assigned settings catalog policy for Windows sets **Defender > Block JavaScript or VBScript from launching downloaded executable content** to **Block**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Block JavaScript or VBScript from launching downloaded executable content** and set it to **Block**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/security/threat-protection/microsoft-defender-atp/attack-surface-reduction)

<!--- Results --->
%TestResult%
