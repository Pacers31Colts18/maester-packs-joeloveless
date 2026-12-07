#### Description

This setting is organization specific. NCSC enables it, but whether to enforce it depends on the applications your organization runs, so this test is always skipped.

NCSC Device Security Guidance - Windows 11, recommendation ApplicationControl.5.

This test is always skipped: Organization specific: decide whether your organization requires this setting.

#### Remediation action

This is organization specific. If your organization requires it:

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open (or create) a settings catalog policy for Windows 10 and later.
2. Add **Smart Screen** > **Prevent Override For Files In Shell** and set it to **Enabled**.
3. Assign the policy to your Windows devices.

<!--- Results --->
%TestResult%
