#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation FileBlock.39.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Visio 2016 > Visio Options > Security > Trust Center > File Block Settings > Visio 5.0 or earlier Binary Drawings, Templates and Stencils (User)** to **Enabled**, with **File block setting: (User)** set to **Open/Save blocked** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Visio 2016** > **Visio Options** > **Security** > **Trust Center** > **File Block Settings** > **Visio 5.0 or earlier Binary Drawings, Templates and Stencils (User)** and set it to **Enabled**, then set **File block setting: (User)** to **Open/Save blocked**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
