#### Description

DoD Microsoft Office 365 ProPlus STIG, recommendation ExternalContent.3.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Excel 2016 > Excel Options > Security > Trust Center > External Content > Don’t allow Dynamic Data Exchange (DDE) server lookup in Excel (User)** to **Enabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Excel 2016** > **Excel Options** > **Security** > **Trust Center** > **External Content** > **Don’t allow Dynamic Data Exchange (DDE) server lookup in Excel (User)** and set it to **Enabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
