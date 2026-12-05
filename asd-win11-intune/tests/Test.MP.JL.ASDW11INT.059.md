#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation OperatingSystemPatching.4.

This test is always skipped: ASD recommends this only where you use a WSUS server, and the server address is yours to set. Whether you need it and what it should say depends on your organisation; review it in your policy. Check **Specify intranet Microsoft update service location** in the settings catalog policy that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Specify intranet Microsoft update service location** and set it to **Enabled** with the value your organisation uses.
3. Assign the policy to your Windows devices.

<!--- Results --->
%TestResult%
