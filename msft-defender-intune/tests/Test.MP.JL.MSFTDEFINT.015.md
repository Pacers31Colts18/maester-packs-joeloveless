#### Description

Microsoft Defender for Endpoint Security Baseline - v24H1, recommendation OperatingSystemDrives.1.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > Windows Components > BitLocker Drive Encryption > Operating System Drives > Allow devices compliant with InstantGo or HSTI to opt out of pre-boot PIN.** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **Windows Components** > **BitLocker Drive Encryption** > **Operating System Drives** > **Allow devices compliant with InstantGo or HSTI to opt out of pre-boot PIN.** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/BitLocker-csp/)

<!--- Results --->
%TestResult%
