#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation EdgeWebsiteTypoProtection.1.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Edge Website Typo Protection settings > Prevent bypassing Edge Website Typo Protection prompts for sites** to **Enabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Edge Website Typo Protection settings** > **Prevent bypassing Edge Website Typo Protection prompts for sites** and set it to **Enabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
