#### Description

DoD Windows 11 STIG, recommendation WN11-UR-000120.

The test passes when an assigned settings catalog policy for Windows sets **User Rights > Load Unload Device Drivers** to **Administrators**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **User Rights** > **Load Unload Device Drivers** and set it to **Administrators**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-UserRights#loadunloaddevicedrivers)

<!--- Results --->
%TestResult%
