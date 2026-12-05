#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation SafeMode.1.

This test is always skipped: ASD sets this registry value with Group Policy preferences; Intune has no setting for it, so check it on the devices or in the script that sets it. Check **SafeModeBlockNonAdmins** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **SafeModeBlockNonAdmins** to **REG\_DWORD 1** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
