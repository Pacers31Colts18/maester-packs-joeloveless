#### Description

ASD Blueprint for Secure Cloud - Microsoft Edge Hardening, recommendation IdentityAndSignIn.2.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Identity and sign-in > Enable sign-in to Microsoft Edge using non-Microsoft accounts** to **Disabled**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Identity and sign-in** > **Enable sign-in to Microsoft Edge using non-Microsoft accounts** and set it to **Disabled**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
