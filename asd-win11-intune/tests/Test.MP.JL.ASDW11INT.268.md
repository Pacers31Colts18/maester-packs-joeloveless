#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation SecurityPolicies.7.

The test passes when an assigned settings catalog policy for Windows sets **Search > Allow Indexing Encrypted Stores Or Items** to **Block**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Search** > **Allow Indexing Encrypted Stores Or Items** and set it to **Block**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Search#allowindexingencryptedstoresoritems)

<!--- Results --->
%TestResult%
