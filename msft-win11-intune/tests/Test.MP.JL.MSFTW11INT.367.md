#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation DeviceProtection.5.

The test passes when an assigned settings catalog policy for Windows sets **Device Guard > Machine Identity Isolation** to **(Disabled) Machine password is only LSASS-bound and stored in $MACHINE.ACC registry key.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Device Guard** > **Machine Identity Isolation** and set it to **(Disabled) Machine password is only LSASS-bound and stored in $MACHINE.ACC registry key.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-DeviceGuard#machineidentityisolation)

<!--- Results --->
%TestResult%
