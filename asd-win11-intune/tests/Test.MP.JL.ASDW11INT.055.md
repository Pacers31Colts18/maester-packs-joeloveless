#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation OperatingSystemPatching.1.3.

This test is always skipped: ASD leaves the scheduled install time to the organisation. Any time is valid, so the pack cannot call one wrong; review it in your policy. Check **Configure Automatic Updates: Scheduled install time** in the settings catalog policy that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Configure Automatic Updates: Scheduled install time** and set it to **Enabled** with the value your organisation uses.
3. Assign the policy to your Windows devices.

<!--- Results --->
%TestResult%
