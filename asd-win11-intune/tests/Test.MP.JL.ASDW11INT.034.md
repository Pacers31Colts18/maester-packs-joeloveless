#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation ExploitProtection.1.

This test is always skipped: ASD sets this to Enabled with an exploit protection configuration file your organisation builds. The pack cannot judge the contents of that file; review it in your policy. Check **Use a common set of exploit protection settings** in the settings catalog policy that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Use a common set of exploit protection settings** and set it to **Enabled** with the value your organisation uses.
3. Assign the policy to your Windows devices.

<!--- Results --->
%TestResult%
