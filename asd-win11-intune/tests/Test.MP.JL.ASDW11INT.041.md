#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation LocalAdministratorAccounts.4.

This test is always skipped: Disabled means the setting is left unconfigured, which a test of configured policies cannot show. Check **Name of administrator account to manage** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Name of administrator account to manage** to **Disabled** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
