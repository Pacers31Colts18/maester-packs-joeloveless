#### Description

NCSC Device Security Guidance - Windows 11, recommendation Defender.8.

The test passes when an assigned settings catalog policy for Windows sets **Defender > Excluded Processes** to **%windir%\\System32\\ApplicationFrameHost.exe, %windir%\\System32\\SearchIndexer.exe, %ProgramFiles%\\Windows Defender\\MSASCuiL.exe, %ProgramFiles%\\Windows Defender\\MSASCui.exe, %ProgramFiles%\\Windows Defender\\MpCmdRun.exe, %ProgramFiles%\\Windows Defender\\MsMpEng.exe, %ProgramFiles%\\Windows Defender\\NisSrv.exe, %windir%\\System32\\wlanext.exe, %windir%\\System32\\Lsalso.exe, %windir%\\System32\\AppVClient.exe**, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Defender** > **Excluded Processes** and set it to **%windir%\\System32\\ApplicationFrameHost.exe, %windir%\\System32\\SearchIndexer.exe, %ProgramFiles%\\Windows Defender\\MSASCuiL.exe, %ProgramFiles%\\Windows Defender\\MSASCui.exe, %ProgramFiles%\\Windows Defender\\MpCmdRun.exe, %ProgramFiles%\\Windows Defender\\MsMpEng.exe, %ProgramFiles%\\Windows Defender\\NisSrv.exe, %windir%\\System32\\wlanext.exe, %windir%\\System32\\Lsalso.exe, %windir%\\System32\\AppVClient.exe**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

#### Related links

- [Microsoft Learn](https://docs.microsoft.com/windows/client-management/mdm/policy-csp-Defender#excludedprocesses)

<!--- Results --->
%TestResult%
