#### Description

Microsoft 365 Apps for Enterprise Security Baseline, recommendation SecurityForm.6.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Outlook 2016 > Security > Security Form Settings > Outlook Security Mode (User)** to **Enabled**, with **Retrieving CRLs (Certificate Revocation Lists) (User)** set to **Enabled** and **user\_vendor\_msft\_policy\_config\_outlk16v2~policy~l\_microsoftofficeoutlook~l\_security~l\_cryptography~l\_signaturestatusdialog\_l\_retrievingcrlscertificaterevocationlists\_v2\_l\_empty31** set to **When online always retreive the CRL** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Outlook 2016** > **Security** > **Security Form Settings** > **Outlook Security Mode (User)** and set it to **Enabled**, then set **Retrieving CRLs (Certificate Revocation Lists) (User)** to **Enabled** and **user\_vendor\_msft\_policy\_config\_outlk16v2~policy~l\_microsoftofficeoutlook~l\_security~l\_cryptography~l\_signaturestatusdialog\_l\_retrievingcrlscertificaterevocationlists\_v2\_l\_empty31** to **When online always retreive the CRL**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
