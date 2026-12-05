#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation CommandPrompt.1.

The test passes when an assigned settings catalog policy for Windows sets **Administrative Templates > System > Prevent access to the command prompt (User)** to **Enabled**, with **Disable the command prompt script processing also? (User)** set to **Yes** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Administrative Templates** > **System** > **Prevent access to the command prompt (User)** and set it to **Enabled**, then set **Disable the command prompt script processing also? (User)** to **Yes**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-admx-shellcommandpromptregedittools#admx-shellcommandpromptregedittools-disablecmd)

<!--- Results --->
%TestResult%
