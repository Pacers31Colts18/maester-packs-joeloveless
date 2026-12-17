#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Security.15.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 > Security Settings > Control how Office handles form-based sign-in prompts (User)** to **Enabled**, with **Specify hosts allowed to show form-based sign-in prompts to users: (User)** set to **;** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016** > **Security Settings** > **Control how Office handles form-based sign-in prompts (User)** and set it to **Enabled**, then set **Specify hosts allowed to show form-based sign-in prompts to users: (User)** to **;**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
