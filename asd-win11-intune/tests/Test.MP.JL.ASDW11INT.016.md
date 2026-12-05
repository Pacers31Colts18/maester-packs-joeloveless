#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation ControlledFolderAccess.3.

This test is always skipped: ASD sets Configure protected folders to Enabled with a list of folders your organisation chooses. The pack cannot know which folders you need protected, so it cannot judge the list; review it in your policy. Check **Configure protected folders** in the settings catalog policy that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Configure protected folders** and set it to **Enabled** with the value your organisation uses.
3. Assign the policy to your Windows devices.

<!--- Results --->
%TestResult%
