#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation DeviceProtection.3.

The test passes when an assigned settings catalog policy for Windows sets **Device Guard > Configure System Guard Launch** to **Unmanaged Enables Secure Launch if supported by hardware**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Device Guard** > **Configure System Guard Launch** and set it to **Unmanaged Enables Secure Launch if supported by hardware**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-deviceguard#configuresystemguardlaunch)

<!--- Results --->
%TestResult%
