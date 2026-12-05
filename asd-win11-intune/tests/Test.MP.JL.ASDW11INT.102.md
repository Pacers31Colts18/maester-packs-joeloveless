#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation AuditEventManagement.2.

This test is always skipped: ASD sets Configure Windows NTP Client to Enabled with an NtpServer your organisation chooses. The pack cannot know your time source; review it in your policy. Check **Configure Windows NTP Client** in the settings catalog policy that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Configure Windows NTP Client** and set it to **Enabled** with the value your organisation uses.
3. Assign the policy to your Windows devices.

<!--- Results --->
%TestResult%
