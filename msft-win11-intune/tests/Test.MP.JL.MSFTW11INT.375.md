#### Description

Microsoft Security Baseline for Windows 10 and later - 26H2, recommendation ExperienceAndPrivacy.6.

The test passes when an assigned settings catalog policy for Windows sets **Experience > Allow Windows Spotlight (User)** to **Allow**, with **Allow Third Party Suggestions In Windows Spotlight (User)** set to **Block** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Experience** > **Allow Windows Spotlight (User)** and set it to **Allow**, then set **Allow Third Party Suggestions In Windows Spotlight (User)** to **Block**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Experience#allowwindowsspotlight)

<!--- Results --->
%TestResult%
