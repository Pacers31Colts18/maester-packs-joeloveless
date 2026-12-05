#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation LocalAdministratorAccounts.3.

This test is always skipped: Intune sets password encryption only when the password is backed up to Active Directory; check it there if you back up to Active Directory. Check **Enable password encryption** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Enable password encryption** to **Enabled** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
