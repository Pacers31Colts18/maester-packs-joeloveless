#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation FileBlock.49.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Word 2016 > Word Options > Security > Trust Center > File Block Settings > Word 2007 and later binary documents and templates (User)** to **Enabled**, with **File block setting: (User)** set to **Open/Save blocked, use open policy, or Block** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Word 2016** > **Word Options** > **Security** > **Trust Center** > **File Block Settings** > **Word 2007 and later binary documents and templates (User)** and set it to **Enabled**, then set **File block setting: (User)** to **Open/Save blocked, use open policy, or Block**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
