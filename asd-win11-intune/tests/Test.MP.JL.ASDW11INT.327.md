#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation WindowsSearch.1.

The test passes when an assigned settings catalog policy for Windows sets **Search > Do Not Use Web Results** to **Not allowed. Queries won't be performed on the web and web results won't be displayed when a user performs a query in Search.**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Search** > **Do Not Use Web Results** and set it to **Not allowed. Queries won't be performed on the web and web results won't be displayed when a user performs a query in Search.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Search#donotusewebresults)

<!--- Results --->
%TestResult%
