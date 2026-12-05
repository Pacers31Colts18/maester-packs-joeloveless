#### Description

ASD Blueprint for Secure Cloud - Windows Hardening, recommendation WebProxyAutoDiscoveryProtocol.1.

This test is always skipped: ASD disables WPAD with a hosts file entry, which no Intune setting writes; check it on the devices. Check **hosts file entry 255.255.255.255 wpad** on the devices, or in the results of the script that sets it.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Scripts and remediations**.
2. Set **hosts file entry 255.255.255.255 wpad** to **Present** with a remediation or platform script, and assign it to your devices.

<!--- Results --->
%TestResult%
