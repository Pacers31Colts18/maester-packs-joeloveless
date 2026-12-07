#### Description

NCSC Device Security Guidance - Windows 11, recommendation Defender.7.

The test passes when an assigned settings catalog policy for Windows sets **Defender > Excluded Paths** to **%ProgramFiles%\\Microsoft\\, %ProgramFiles%\\Windows Defender Advanced Threat Protection\\, %ProgramFiles%\\Windows Defender\\, %ProgramFiles(x86)%\\Windows Defender\\, %windir%\\Security\\Database\\\*.chk, %windir%\\Security\\Database\\\\.edb, windir%\\Security\\Database\\\*.jrs, %windir%\\Security\\Database\\\*.log, %windir%\\Security\\Database\\\*.sdb, %windir%\\Security\\Database\\\*.xml, %windir%\\Security\\Database\\\*.csv, %windir%\\Security\\Database\\\*.cmtx, %windir%\\SoftwareDistribution\\Datastore\\Datastore.edb, %windir%\\SoftwareDistribution\\Datastore\\Logs\\edb\*.jrs, %windir%\\SoftwareDistribution\\Datastore\\\\\\\\Logs\\edb.chk, %windir%\\SoftwareDistribution\\Datastore\\Logs\\tmp.edb, %windir%\\SoftwareDistribution\\Datastore\\Logs\\res\*.log, %windir%\\SoftwareDistribution\\Datastore\\Logs\\res\*.jrs, %ProgramFiles(x86)%\\Microsoft Intune Management Extension\\Content\\, %windir%\\IMECache\\**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Excluded Paths** and set it to **%ProgramFiles%\\Microsoft\\, %ProgramFiles%\\Windows Defender Advanced Threat Protection\\, %ProgramFiles%\\Windows Defender\\, %ProgramFiles(x86)%\\Windows Defender\\, %windir%\\Security\\Database\\\*.chk, %windir%\\Security\\Database\\\\.edb, windir%\\Security\\Database\\\*.jrs, %windir%\\Security\\Database\\\*.log, %windir%\\Security\\Database\\\*.sdb, %windir%\\Security\\Database\\\*.xml, %windir%\\Security\\Database\\\*.csv, %windir%\\Security\\Database\\\*.cmtx, %windir%\\SoftwareDistribution\\Datastore\\Datastore.edb, %windir%\\SoftwareDistribution\\Datastore\\Logs\\edb\*.jrs, %windir%\\SoftwareDistribution\\Datastore\\\\\\\\Logs\\edb.chk, %windir%\\SoftwareDistribution\\Datastore\\Logs\\tmp.edb, %windir%\\SoftwareDistribution\\Datastore\\Logs\\res\*.log, %windir%\\SoftwareDistribution\\Datastore\\Logs\\res\*.jrs, %ProgramFiles(x86)%\\Microsoft Intune Management Extension\\Content\\, %windir%\\IMECache\\**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Defender#excludedpaths)

<!--- Results --->
%TestResult%
