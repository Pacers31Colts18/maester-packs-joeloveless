#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation NetworkAuthentication.1.

This test is always skipped: The Intune settings catalog has no setting for Network security: Configure encryption types allowed for Kerberos, so a test of policy cannot see it; check it on the devices. Check **Network security: Configure encryption types allowed for Kerberos** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **Network security: Configure encryption types allowed for Kerberos** to **AES128\_HMAC\_SHA1, AES256\_HMAC\_SHA1** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
