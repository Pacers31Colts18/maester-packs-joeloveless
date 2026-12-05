#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation MeasuredBoot.1.

This test is always skipped: Measured Boot is a hardware and firmware capability, not an Intune setting; check it on the devices. Check **Measured Boot** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Measured Boot** to **Used on workstations that support it** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
