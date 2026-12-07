#### Description

NCSC Device Security Guidance - Windows 11, recommendation SurfaceDFCI.2.

The test passes when an assigned configuration profile sets **Surface DFCI > bootFromBuiltInNetworkAdapters** to **notConfigured**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open the
   configuration profile.
2. Set **Surface DFCI** > **bootFromBuiltInNetworkAdapters** to **notConfigured**.
3. Assign the profile to your devices, and remove any other assigned profile that sets it to something else.

<!--- Results --->
%TestResult%
