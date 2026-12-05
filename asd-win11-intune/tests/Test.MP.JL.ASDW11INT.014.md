#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation ControlledFolderAccess.1.

This test is always skipped: ASD sets Configure allowed applications to Enabled with a list of apps your organisation chooses. The pack cannot know which apps you trust, so it cannot judge the list; review it in your policy. Check **Configure allowed applications** in the settings catalog policy that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Configure allowed applications** and set it to **Enabled** with the value your organisation uses.
3. Assign the policy to your Windows devices.

<!--- Results --->
%TestResult%
