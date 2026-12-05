#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation NetbiosOverTcpip.1.

This test is always skipped: NetBIOS over TCP/IP is set per network interface, not by an Intune setting; check it on the devices. Check **NetBIOS over TCP/IP** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **NetBIOS over TCP/IP** to **Disabled on every network interface** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
