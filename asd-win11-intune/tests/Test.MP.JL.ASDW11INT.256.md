#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation ReportingSystemInformation.3.

This test is always skipped: ASD sets Configure Corporate Windows Error Reporting to Enabled with a server and port your organisation chooses. The pack cannot know your reporting server; review it in your policy. Check **Configure Corporate Windows Error Reporting** in the settings catalog policy that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Configure Corporate Windows Error Reporting** and set it to **Enabled** with the value your organisation uses.
3. Assign the policy to your Windows devices.

<!--- Results --->
%TestResult%
