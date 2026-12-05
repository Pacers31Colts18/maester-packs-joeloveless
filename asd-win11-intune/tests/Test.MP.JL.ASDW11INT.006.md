#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation CredentialProtection.4.2.

The test passes when an assigned settings catalog policy for Windows sets **Device Guard > Require Platform Security Features** to **Turns on VBS with Secure Boot and direct memory access (DMA). DMA requires hardware support.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Device Guard** > **Require Platform Security Features** and set it to **Turns on VBS with Secure Boot and direct memory access (DMA). DMA requires hardware support.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-deviceguard#requireplatformsecurityfeatures)

<!--- Results --->
%TestResult%
