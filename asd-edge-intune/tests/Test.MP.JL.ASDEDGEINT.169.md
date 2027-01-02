#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation StartupHomePageAndNewTabPage.10.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Startup, home page and new tab page > Hide App Launcher on Microsoft Edge new tab page** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Startup, home page and new tab page** > **Hide App Launcher on Microsoft Edge new tab page** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
