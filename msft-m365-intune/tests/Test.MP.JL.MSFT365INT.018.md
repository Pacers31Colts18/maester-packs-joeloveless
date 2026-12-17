#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation DataRecovery.1.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Excel 2016 > Data Recovery > Do not show data extraction options when opening corrupt workbooks (User)** to **Enabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Excel 2016** > **Data Recovery** > **Do not show data extraction options when opening corrupt workbooks (User)** and set it to **Enabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
