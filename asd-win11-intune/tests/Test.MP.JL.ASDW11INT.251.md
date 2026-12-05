#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation RemoteDesktopServices.13.

This test is always skipped: The Intune settings catalog has no setting for Allow log on through Remote Desktop Services, so a test of policy cannot see it; check it on the devices. Check **Allow log on through Remote Desktop Services** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Allow log on through Remote Desktop Services** to **Remote Desktop Users** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
