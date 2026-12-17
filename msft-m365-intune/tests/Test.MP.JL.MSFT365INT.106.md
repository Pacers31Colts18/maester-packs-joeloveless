#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation Security.24.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Office 2016 > Security Settings > Encryption type for password protected Office Open XML files (User)** to **Enabled**, with **Encryption type: (User)** set to **Microsoft Enhanced RSA and AES Cryptographic Provider,AES 256,256** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Office 2016** > **Security Settings** > **Encryption type for password protected Office Open XML files (User)** and set it to **Enabled**, then set **Encryption type: (User)** to **Microsoft Enhanced RSA and AES Cryptographic Provider,AES 256,256**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
