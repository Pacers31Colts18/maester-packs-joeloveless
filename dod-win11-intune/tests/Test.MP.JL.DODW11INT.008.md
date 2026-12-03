#### Description

DoD Windows 11 STIG, recommendation WN11-AC-000025.

The test passes when an assigned settings catalog policy for Windows sets **Device Lock > Device Password Enabled** to **Enabled**, with **Device Password Expiration** set to **1 to 180** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Device Lock** > **Device Password Enabled** and set it to **Enabled**, then set **Device Password Expiration** to **1 to 180**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/en-us/windows/client-management/mdm/policy-csp-devicelock#devicepasswordenabled)

<!--- Results --->
%TestResult%
