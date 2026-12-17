# DoD Microsoft Office 365 ProPlus STIG

A [Maester Pack](https://maester.dev/docs/packs) that checks your Intune policies against the recommendations of
the [DoD Microsoft Office 365 ProPlus STIG](https://ncp.nist.gov/checklist/953) v3.8. One test per setting; tests are numbered in the order they were added (MP.JL.DOD365INT.001), and each test's description names
its recommendation.

The tests read policy configuration (a policy exists, is assigned and has the value), not whether devices applied it.

## Install and run

    Install-MtPack Pacers31Colts18/maester-packs-joeloveless/dod-m365-intune
    Connect-Maester
    Invoke-Maester -Pack JL.DOD365INT

Maester's default Graph scopes include what the pack reads (`DeviceManagementConfiguration.Read.All`, and
`GroupMember.Read.All` to show group names). An account with the Global Reader role is enough.

## How a setting test decides

A test passes when at least one **assigned** policy sets the setting as the recommendation requires and no other
assigned policy sets it to something else. What a test checks is in its parameters, with the recommendation's values
as defaults (`Get-MtTest -Path ./dod-m365-intune | Select-Object -ExpandProperty Parameters` lists them):

| Parameter | Default | Effect |
| --- | --- | --- |
| `Source` | per test | `settingsCatalog`, `compliance` or `deviceConfiguration`. |
| `Platform` | per test | settingsCatalog: the platform the policy targets, such as `windows10`. |
| `SettingDefinitionId` | per test | settingsCatalog: the setting checked. (`Property` and `ODataType` for the other sources.) |
| `Expected` | per test | The value the recommendation requires. |
| `PolicyNameFilter` | none | Only policies whose name matches this wildcard count. |
| `IncludeUnassigned` | `false` | Count policies that are not assigned to anything. |
| `AllowConflicts` | `false` | Pass even when a counted policy sets a conflicting value. |

Changing `Source`, `Platform`, `SettingDefinitionId` or `Expected` in the config changes what the test checks; the
result row records that the value came from `Config`. Set a filter for every test at once with `GlobalSettings`, or
tune one test with `TestSettings`, in `maester-config.json`:

```json
{
  "GlobalSettings": { "JLIntune.PolicyNameFilter": "W11-CIS-*" }
}
```

## Moving to a new benchmark version

The benchmark's name and version are set in one place: `tests/frameworks/dod-m365int.json` (`Name`,
`Version`). Maester writes that version on every result row.

1. Change `Version` in the framework file.
2. Run `Test-JLMaesterPack`. It fails and lists each text that still names the old version (the manifest
   `Description`, the guide `Summary`, this README and the repository README). Update them.
3. Update the tests whose recommendations changed, and the `Requirements` in the framework file: add new
   recommendation IDs, remove withdrawn ones.
4. Bump `Version` in `maester-pack.json` and add a `## dod-m365-intune <version>` entry to `CHANGELOG.md`.

The pack's Code and test IDs stay the same, so `Update-MtPack` moves everyone to the new release.

## Tests

| ID | Recommendation # | Title | Severity |
| --- | --- | --- | --- |
| MP.JL.DOD365INT.001 | MSSecurityGuide.1 | Block Flash activation in Office documents is set to Enabled | Medium |
| MP.JL.DOD365INT.002 | MSSecurityGuide.2 | Block Flash activation in Office documents: Block Flash player in Office (Device) is set to Enabled: Block all activation | Medium |
| MP.JL.DOD365INT.003 | TrustCenter.1 | Block macros from running in Office files from the Internet (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.004 | TrustCenter.2 | Disable Trust Bar Notification for unsigned application add-ins and block them (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.005 | TrustCenter.3 | Require that application add-ins are signed by Trusted Publisher (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.006 | TrustCenter.4 | VBA Macro Notification Settings (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.007 | TrustCenter.5 | VBA Macro Notification Settings (User): user_vendor_msft_policy_config_access16v2~policy~l_microsoftofficeaccess~l_applicationsettings~l_security~l_trustcenter_l_vbawarningspolicy_l_empty is set to Enabled: Disable all except digitally signed macros, Disable all without notification | Medium |
| MP.JL.DOD365INT.008 | DataRecovery.1 | Do not show data extraction options when opening corrupt workbooks (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.009 | Advanced.1 | Ask to update automatic links (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.010 | General.1 | Load pictures from Web pages not created in Excel (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.011 | Save.1 | Disable AutoRepublish (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.012 | Save.2 | Do not show AutoRepublish warning alert (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.013 | Security.1 | Force file extension to match file type (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.014 | Security.2 | Force file extension to match file type (User): user_vendor_msft_policy_config_excel16v2~policy~l_microsoftofficeexcel~l_exceloptions~l_security_l_forcefileextenstionstomatch_l_empty is set to Enabled: Always match file type | Medium |
| MP.JL.DOD365INT.015 | Security.3 | Scan encrypted macros in Excel Open XML workbooks (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.016 | Security.4 | Scan encrypted macros in Excel Open XML workbooks (User): user_vendor_msft_policy_config_excel16v2~policy~l_microsoftofficeexcel~l_exceloptions~l_security_l_determinewhethertoforceencryptedexcel_l_determinewhethertoforceencryptedexceldropid is set to Enabled: Scan encrypted macros (default) | Medium |
| MP.JL.DOD365INT.017 | TrustCenter.6 | Block macros from running in Office files from the Internet (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.018 | ExternalContent.1 | Always prevent untrusted Microsoft Query files from opening (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.019 | ExternalContent.2 | Don’t allow Dynamic Data Exchange (DDE) server launch in Excel (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.020 | ExternalContent.3 | Don’t allow Dynamic Data Exchange (DDE) server lookup in Excel (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.021 | FileBlock.1 | dBase III / IV files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.022 | FileBlock.2 | dBase III / IV files (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy | Medium |
| MP.JL.DOD365INT.023 | FileBlock.3 | Dif and Sylk files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.024 | FileBlock.4 | Dif and Sylk files (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy | Medium |
| MP.JL.DOD365INT.025 | FileBlock.5 | Excel 2 macrosheets and add-in files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.026 | FileBlock.6 | Excel 2 macrosheets and add-in files (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.027 | FileBlock.7 | Excel 2 worksheets (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.028 | FileBlock.8 | Excel 2 worksheets (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.029 | FileBlock.9 | Excel 3 macrosheets and add-in files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.030 | FileBlock.10 | Excel 3 macrosheets and add-in files (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.031 | FileBlock.11 | Excel 3 worksheets (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.032 | FileBlock.12 | Excel 3 worksheets (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.033 | FileBlock.13 | Excel 4 macrosheets and add-in files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.034 | FileBlock.14 | Excel 4 macrosheets and add-in files (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.035 | FileBlock.15 | Excel 4 workbooks (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.036 | FileBlock.16 | Excel 4 workbooks (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.037 | FileBlock.17 | Excel 4 worksheets (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.038 | FileBlock.18 | Excel 4 worksheets (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.039 | FileBlock.19 | Excel 95 workbooks (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.040 | FileBlock.20 | Excel 95 workbooks (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.041 | FileBlock.21 | Excel 95-97 workbooks and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.042 | FileBlock.22 | Excel 95-97 workbooks and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.043 | FileBlock.23 | Set default file block behavior (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.044 | FileBlock.24 | Set default file block behavior (User): user_vendor_msft_policy_config_excel16v2~policy~l_microsoftofficeexcel~l_exceloptions~l_security~l_trustcenter~l_fileblocksettings_l_setdefaultfileblockbehavior_l_setdefaultfileblockbehaviordropid is set to Enabled: Blocked files are not opened | Medium |
| MP.JL.DOD365INT.045 | FileBlock.25 | Web pages and Excel 2003 XML spreadsheets (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.046 | FileBlock.26 | Web pages and Excel 2003 XML spreadsheets (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.047 | ProtectedView.1 | Always open untrusted database files in Protected View (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.048 | ProtectedView.2 | Do not open files from the Internet zone in Protected View (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.049 | ProtectedView.3 | Do not open files in unsafe locations in Protected View (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.050 | ProtectedView.4 | Set document behavior if file validation fails (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.051 | ProtectedView.5 | Set document behavior if file validation fails (User): user_vendor_msft_policy_config_excel16v2~policy~l_microsoftofficeexcel~l_exceloptions~l_security~l_trustcenter~l_protectedview_l_setdocumentbehavioriffilevalidationfails_l_setdocumentbehavioriffilevalidationfailsdropid is set to Enabled: Open in Protected View, Block files | Medium |
| MP.JL.DOD365INT.052 | ProtectedView.6 | Set document behavior if file validation fails (User): Checked: Allow edit.  Unchecked: Do not allow edit. (User) is set to Enabled: False | Medium |
| MP.JL.DOD365INT.053 | ProtectedView.7 | Turn off Protected View for attachments opened from Outlook (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.054 | TrustCenter.7 | Require that application add-ins are signed by Trusted Publisher (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.055 | TrustCenter.8 | Require that application add-ins are signed by Trusted Publisher (User): Disable Trust Bar Notification for unsigned application add-ins and block them (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.056 | TrustedLocations.1 | Allow Trusted Locations on the network (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.057 | TrustCenter.9 | VBA Macro Notification Settings (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.058 | TrustCenter.10 | VBA Macro Notification Settings (User): user_vendor_msft_policy_config_excel16v2~policy~l_microsoftofficeexcel~l_exceloptions~l_security~l_trustcenter_l_vbawarningspolicy_l_empty4 is set to Enabled: Disable all except digitally signed macros, Disable all without notification | Medium |
| MP.JL.DOD365INT.059 | Security.5 | Turn off file validation (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.060 | Security.6 | WEBSERVICE Function Notification Settings (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.061 | Security.7 | WEBSERVICE Function Notification Settings (User): user_vendor_msft_policy_config_excel16v2~policy~l_microsoftofficeexcel~l_exceloptions~l_security_l_webcontentwarninglevel_l_webcontentwarninglevelvalue is set to Enabled: Disable all with notification, Disable all without notification | Medium |
| MP.JL.DOD365INT.062 | MicrosoftLyncFeaturePolicies.1 | Configure SIP security mode is set to Enabled | Medium |
| MP.JL.DOD365INT.063 | MicrosoftLyncFeaturePolicies.2 | Disable HTTP fallback for SIP connection is set to Enabled | Medium |
| MP.JL.DOD365INT.064 | Customize.1 | Disable UI extending from documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.065 | Customize.2 | Disable UI extending from documents and templates (User): Disallow in Access (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.066 | Customize.3 | Disable UI extending from documents and templates (User): Disallow in Excel (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.067 | Customize.4 | Disable UI extending from documents and templates (User): Disallow in InfoPath (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.068 | Customize.5 | Disable UI extending from documents and templates (User): Disallow in Outlook (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.069 | Customize.6 | Disable UI extending from documents and templates (User): Disallow in PowerPoint (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.070 | Customize.7 | Disable UI extending from documents and templates (User): Disallow in Project (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.071 | Customize.8 | Disable UI extending from documents and templates (User): Disallow in Publisher (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.072 | Customize.9 | Disable UI extending from documents and templates (User): Disallow in Visio (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.073 | Customize.10 | Disable UI extending from documents and templates (User): Disallow in Word (User) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.074 | Security.8 | ActiveX Control Initialization (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.075 | Security.9 | ActiveX Control Initialization (User): ActiveX Control Initialization: (User) is set to Enabled: 4, 6 | Medium |
| MP.JL.DOD365INT.076 | Security.10 | Automation Security (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.077 | Security.11 | Automation Security (User): Set the Automation Security level (User) is set to Enabled: Use application macro security level, Disable macros by default | Medium |
| MP.JL.DOD365INT.078 | Security.12 | Disable all Trust Bar notifications for security issues (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.079 | Security.13 | Encryption type for password protected Office 97-2003 files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.080 | Security.14 | Encryption type for password protected Office 97-2003 files (User): Encryption type: (User) is set to Enabled: Microsoft Enhanced RSA and AES Cryptographic Provider,AES 256,256 | Medium |
| MP.JL.DOD365INT.081 | Security.15 | Encryption type for password protected Office Open XML files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.082 | Security.16 | Encryption type for password protected Office Open XML files (User): Encryption type: (User) is set to Enabled: Microsoft Enhanced RSA and AES Cryptographic Provider,AES 256,256 | Medium |
| MP.JL.DOD365INT.083 | Security.17 | Load Controls in Forms3 (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.084 | Security.18 | Load Controls in Forms3 (User): Load Controls in Forms3: (User) is set to Enabled: 1, 2, 3, 4 | Medium |
| MP.JL.DOD365INT.085 | Security.19 | Macro Runtime Scan Scope (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.086 | Security.20 | Macro Runtime Scan Scope (User): user_vendor_msft_policy_config_office16v2~policy~l_microsoftofficesystem~l_securitysettings_l_macroruntimescanscope_l_macroruntimescanscopeenum is set to Enabled: Enable for all documents | Medium |
| MP.JL.DOD365INT.087 | Security.21 | Protect document metadata for rights managed Office Open XML Files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.088 | TrustCenter.11 | Allow mix of policy and user locations (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.089 | Server.1 | Disable the Office client from polling the SharePoint Server for published links (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.090 | SmartDocumentsWordExcel.1 | Disable Smart Document's use of manifests (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.091 | TrustCenter.12 | Configure the level of client software diagnostic data sent by Office to Microsoft (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.092 | TrustCenter.13 | Configure the level of client software diagnostic data sent by Office to Microsoft (User): Type of diagnostic data: (User) is set to Enabled: Neither | Medium |
| MP.JL.DOD365INT.093 | IESecurity.1 | Add-on Management is set to Enabled | Medium |
| MP.JL.DOD365INT.094 | IESecurity.2 | Add-on Management: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.095 | IESecurity.3 | Add-on Management: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.096 | IESecurity.4 | Add-on Management: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.097 | IESecurity.5 | Add-on Management: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.098 | IESecurity.6 | Add-on Management: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.099 | IESecurity.7 | Add-on Management: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.100 | IESecurity.8 | Add-on Management: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.101 | IESecurity.9 | Add-on Management: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.102 | IESecurity.10 | Add-on Management: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.103 | IESecurity.11 | Add-on Management: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.104 | IESecurity.12 | Add-on Management: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.105 | IESecurity.13 | Add-on Management: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.106 | IESecurity.14 | Add-on Management: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.107 | IESecurity.15 | Add-on Management: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.108 | IESecurity.16 | Consistent Mime Handling is set to Enabled | Medium |
| MP.JL.DOD365INT.109 | IESecurity.17 | Consistent Mime Handling: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.110 | IESecurity.18 | Consistent Mime Handling: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.111 | IESecurity.19 | Consistent Mime Handling: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.112 | IESecurity.20 | Consistent Mime Handling: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.113 | IESecurity.21 | Consistent Mime Handling: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.114 | IESecurity.22 | Consistent Mime Handling: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.115 | IESecurity.23 | Consistent Mime Handling: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.116 | IESecurity.24 | Consistent Mime Handling: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.117 | IESecurity.25 | Consistent Mime Handling: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.118 | IESecurity.26 | Consistent Mime Handling: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.119 | IESecurity.27 | Consistent Mime Handling: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.120 | IESecurity.28 | Consistent Mime Handling: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.121 | IESecurity.29 | Consistent Mime Handling: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.122 | IESecurity.30 | Consistent Mime Handling: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.123 | IESecurity.31 | Disable user name and password is set to Enabled | Medium |
| MP.JL.DOD365INT.124 | IESecurity.32 | Disable user name and password: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.125 | IESecurity.33 | Disable user name and password: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.126 | IESecurity.34 | Disable user name and password: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.127 | IESecurity.35 | Disable user name and password: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.128 | IESecurity.36 | Disable user name and password: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.129 | IESecurity.37 | Disable user name and password: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.130 | IESecurity.38 | Disable user name and password: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.131 | IESecurity.39 | Disable user name and password: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.132 | IESecurity.40 | Disable user name and password: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.133 | IESecurity.41 | Disable user name and password: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.134 | IESecurity.42 | Disable user name and password: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.135 | IESecurity.43 | Disable user name and password: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.136 | IESecurity.44 | Disable user name and password: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.137 | IESecurity.45 | Disable user name and password: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.138 | IESecurity.46 | Information Bar is set to Enabled | Medium |
| MP.JL.DOD365INT.139 | IESecurity.47 | Information Bar: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.140 | IESecurity.48 | Information Bar: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.141 | IESecurity.49 | Information Bar: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.142 | IESecurity.50 | Information Bar: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.143 | IESecurity.51 | Information Bar: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.144 | IESecurity.52 | Information Bar: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.145 | IESecurity.53 | Information Bar: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.146 | IESecurity.54 | Information Bar: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.147 | IESecurity.55 | Information Bar: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.148 | IESecurity.56 | Information Bar: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.149 | IESecurity.57 | Information Bar: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.150 | IESecurity.58 | Information Bar: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.151 | IESecurity.59 | Information Bar: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.152 | IESecurity.60 | Information Bar: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.153 | IESecurity.61 | Local Machine Zone Lockdown Security is set to Enabled | Medium |
| MP.JL.DOD365INT.154 | IESecurity.62 | Local Machine Zone Lockdown Security: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.155 | IESecurity.63 | Local Machine Zone Lockdown Security: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.156 | IESecurity.64 | Local Machine Zone Lockdown Security: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.157 | IESecurity.65 | Local Machine Zone Lockdown Security: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.158 | IESecurity.66 | Local Machine Zone Lockdown Security: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.159 | IESecurity.67 | Local Machine Zone Lockdown Security: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.160 | IESecurity.68 | Local Machine Zone Lockdown Security: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.161 | IESecurity.69 | Local Machine Zone Lockdown Security: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.162 | IESecurity.70 | Local Machine Zone Lockdown Security: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.163 | IESecurity.71 | Local Machine Zone Lockdown Security: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.164 | IESecurity.72 | Local Machine Zone Lockdown Security: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.165 | IESecurity.73 | Local Machine Zone Lockdown Security: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.166 | IESecurity.74 | Local Machine Zone Lockdown Security: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.167 | IESecurity.75 | Local Machine Zone Lockdown Security: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.168 | IESecurity.76 | Mime Sniffing Safety Feature is set to Enabled | Medium |
| MP.JL.DOD365INT.169 | IESecurity.77 | Mime Sniffing Safety Feature: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.170 | IESecurity.78 | Mime Sniffing Safety Feature: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.171 | IESecurity.79 | Mime Sniffing Safety Feature: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.172 | IESecurity.80 | Mime Sniffing Safety Feature: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.173 | IESecurity.81 | Mime Sniffing Safety Feature: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.174 | IESecurity.82 | Mime Sniffing Safety Feature: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.175 | IESecurity.83 | Mime Sniffing Safety Feature: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.176 | IESecurity.84 | Mime Sniffing Safety Feature: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.177 | IESecurity.85 | Mime Sniffing Safety Feature: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.178 | IESecurity.86 | Mime Sniffing Safety Feature: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.179 | IESecurity.87 | Mime Sniffing Safety Feature: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.180 | IESecurity.88 | Mime Sniffing Safety Feature: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.181 | IESecurity.89 | Mime Sniffing Safety Feature: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.182 | IESecurity.90 | Mime Sniffing Safety Feature: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.183 | IESecurity.91 | Navigate URL is set to Enabled | Medium |
| MP.JL.DOD365INT.184 | IESecurity.92 | Navigate URL: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.185 | IESecurity.93 | Navigate URL: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.186 | IESecurity.94 | Navigate URL: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.187 | IESecurity.95 | Navigate URL: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.188 | IESecurity.96 | Navigate URL: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.189 | IESecurity.97 | Navigate URL: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.190 | IESecurity.98 | Navigate URL: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.191 | IESecurity.99 | Navigate URL: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.192 | IESecurity.100 | Navigate URL: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.193 | IESecurity.101 | Navigate URL: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.194 | IESecurity.102 | Navigate URL: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.195 | IESecurity.103 | Navigate URL: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.196 | IESecurity.104 | Navigate URL: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.197 | IESecurity.105 | Navigate URL: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.198 | IESecurity.106 | Object Caching Protection is set to Enabled | Medium |
| MP.JL.DOD365INT.199 | IESecurity.107 | Object Caching Protection: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.200 | IESecurity.108 | Object Caching Protection: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.201 | IESecurity.109 | Object Caching Protection: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.202 | IESecurity.110 | Object Caching Protection: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.203 | IESecurity.111 | Object Caching Protection: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.204 | IESecurity.112 | Object Caching Protection: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.205 | IESecurity.113 | Object Caching Protection: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.206 | IESecurity.114 | Object Caching Protection: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.207 | IESecurity.115 | Object Caching Protection: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.208 | IESecurity.116 | Object Caching Protection: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.209 | IESecurity.117 | Object Caching Protection: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.210 | IESecurity.118 | Object Caching Protection: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.211 | IESecurity.119 | Object Caching Protection: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.212 | IESecurity.120 | Object Caching Protection: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.213 | IESecurity.121 | Protection From Zone Elevation is set to Enabled | Medium |
| MP.JL.DOD365INT.214 | IESecurity.122 | Protection From Zone Elevation: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.215 | IESecurity.123 | Protection From Zone Elevation: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.216 | IESecurity.124 | Protection From Zone Elevation: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.217 | IESecurity.125 | Protection From Zone Elevation: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.218 | IESecurity.126 | Protection From Zone Elevation: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.219 | IESecurity.127 | Protection From Zone Elevation: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.220 | IESecurity.128 | Protection From Zone Elevation: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.221 | IESecurity.129 | Protection From Zone Elevation: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.222 | IESecurity.130 | Protection From Zone Elevation: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.223 | IESecurity.131 | Protection From Zone Elevation: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.224 | IESecurity.132 | Protection From Zone Elevation: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.225 | IESecurity.133 | Protection From Zone Elevation: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.226 | IESecurity.134 | Protection From Zone Elevation: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.227 | IESecurity.135 | Protection From Zone Elevation: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.228 | IESecurity.136 | Restrict ActiveX Install is set to Enabled | Medium |
| MP.JL.DOD365INT.229 | IESecurity.137 | Restrict ActiveX Install: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.230 | IESecurity.138 | Restrict ActiveX Install: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.231 | IESecurity.139 | Restrict ActiveX Install: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.232 | IESecurity.140 | Restrict ActiveX Install: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.233 | IESecurity.141 | Restrict ActiveX Install: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.234 | IESecurity.142 | Restrict ActiveX Install: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.235 | IESecurity.143 | Restrict ActiveX Install: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.236 | IESecurity.144 | Restrict ActiveX Install: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.237 | IESecurity.145 | Restrict ActiveX Install: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.238 | IESecurity.146 | Restrict ActiveX Install: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.239 | IESecurity.147 | Restrict ActiveX Install: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.240 | IESecurity.148 | Restrict ActiveX Install: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.241 | IESecurity.149 | Restrict ActiveX Install: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.242 | IESecurity.150 | Restrict ActiveX Install: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.243 | IESecurity.151 | Restrict File Download is set to Enabled | Medium |
| MP.JL.DOD365INT.244 | IESecurity.152 | Restrict File Download: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.245 | IESecurity.153 | Restrict File Download: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.246 | IESecurity.154 | Restrict File Download: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.247 | IESecurity.155 | Restrict File Download: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.248 | IESecurity.156 | Restrict File Download: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.249 | IESecurity.157 | Restrict File Download: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.250 | IESecurity.158 | Restrict File Download: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.251 | IESecurity.159 | Restrict File Download: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.252 | IESecurity.160 | Restrict File Download: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.253 | IESecurity.161 | Restrict File Download: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.254 | IESecurity.162 | Restrict File Download: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.255 | IESecurity.163 | Restrict File Download: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.256 | IESecurity.164 | Restrict File Download: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.257 | IESecurity.165 | Restrict File Download: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.258 | IESecurity.166 | Saved from URL is set to Enabled | Medium |
| MP.JL.DOD365INT.259 | IESecurity.167 | Saved from URL: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.260 | IESecurity.168 | Saved from URL: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.261 | IESecurity.169 | Saved from URL: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.262 | IESecurity.170 | Saved from URL: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.263 | IESecurity.171 | Saved from URL: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.264 | IESecurity.172 | Saved from URL: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.265 | IESecurity.173 | Saved from URL: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.266 | IESecurity.174 | Saved from URL: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.267 | IESecurity.175 | Saved from URL: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.268 | IESecurity.176 | Saved from URL: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.269 | IESecurity.177 | Saved from URL: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.270 | IESecurity.178 | Saved from URL: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.271 | IESecurity.179 | Saved from URL: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.272 | IESecurity.180 | Saved from URL: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.273 | IESecurity.181 | Scripted Window Security Restrictions is set to Enabled | Medium |
| MP.JL.DOD365INT.274 | IESecurity.182 | Scripted Window Security Restrictions: excel.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.275 | IESecurity.183 | Scripted Window Security Restrictions: exprwd.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.276 | IESecurity.184 | Scripted Window Security Restrictions: groove.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.277 | IESecurity.185 | Scripted Window Security Restrictions: msaccess.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.278 | IESecurity.186 | Scripted Window Security Restrictions: mse7.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.279 | IESecurity.187 | Scripted Window Security Restrictions: mspub.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.280 | IESecurity.188 | Scripted Window Security Restrictions: onent.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.281 | IESecurity.189 | Scripted Window Security Restrictions: outlook.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.282 | IESecurity.190 | Scripted Window Security Restrictions: powerpnt.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.283 | IESecurity.191 | Scripted Window Security Restrictions: pptview.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.284 | IESecurity.192 | Scripted Window Security Restrictions: spDesign.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.285 | IESecurity.193 | Scripted Window Security Restrictions: visio.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.286 | IESecurity.194 | Scripted Window Security Restrictions: winproj.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.287 | IESecurity.195 | Scripted Window Security Restrictions: winword.exe (Device) is set to Enabled: True | Medium |
| MP.JL.DOD365INT.288 | Cryptography.1 | Do not display 'Publish to GAL' button (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.289 | SecurityForm.1 | Outlook Security Mode (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.290 | SecurityForm.2 | Outlook Security Mode (User): Allow Active X One Off Forms (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.291 | SecurityForm.3 | Outlook Security Mode (User): Allow Active X One Off Forms (User), Sets which ActiveX controls to allow. is set to Enabled: Enabled, Load only Outlook Controls | Medium |
| MP.JL.DOD365INT.292 | SecurityForm.4 | Outlook Security Mode (User): Allow hyperlinks in suspected phishing e-mail messages (User) is set to Enabled: Disabled | Medium |
| MP.JL.DOD365INT.293 | SecurityForm.5 | Outlook Security Mode (User): Allow scripts in one-off Outlook forms (User) is set to Enabled: Disabled | Medium |
| MP.JL.DOD365INT.294 | SecurityForm.6 | Outlook Security Mode (User): Allow users to demote attachments to Level 2 (User) is set to Enabled: Disabled | Medium |
| MP.JL.DOD365INT.295 | SecurityForm.7 | Outlook Security Mode (User): Authentication with Exchange Server (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.296 | SecurityForm.8 | Outlook Security Mode (User): Authentication with Exchange Server (User), Select the authentication with Exchange server. (User) is set to Enabled: Enabled, Kerberos Password Authentication | Medium |
| MP.JL.DOD365INT.297 | SecurityForm.9 | Outlook Security Mode (User): Configure Outlook object model prompt when accessing an address book (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.298 | SecurityForm.10 | Outlook Security Mode (User): Configure Outlook object model prompt when accessing an address book (User), Guard behavior: (User) is set to Enabled: Enabled, Automatically Deny | Medium |
| MP.JL.DOD365INT.299 | SecurityForm.11 | Outlook Security Mode (User): Configure Outlook object model prompt When accessing the Formula property of a UserProperty object (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.300 | SecurityForm.12 | Outlook Security Mode (User): Configure Outlook object model prompt When accessing the Formula property of a UserProperty object (User), Guard behavior: (User) is set to Enabled: Enabled, Automatically Deny | Medium |
| MP.JL.DOD365INT.301 | SecurityForm.13 | Outlook Security Mode (User): Configure Outlook object model prompt when executing Save As (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.302 | SecurityForm.14 | Outlook Security Mode (User): Configure Outlook object model prompt when executing Save As (User), Guard behavior: (User) is set to Enabled: Enabled, Automatically Deny | Medium |
| MP.JL.DOD365INT.303 | SecurityForm.15 | Outlook Security Mode (User): Configure Outlook object model prompt when reading address information (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.304 | SecurityForm.16 | Outlook Security Mode (User): Configure Outlook object model prompt when reading address information (User), Guard behavior: (User) is set to Enabled: Enabled, Automatically Deny | Medium |
| MP.JL.DOD365INT.305 | SecurityForm.17 | Outlook Security Mode (User): Configure Outlook object model prompt when responding to meeting and task requests (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.306 | SecurityForm.18 | Outlook Security Mode (User): Configure Outlook object model prompt when responding to meeting and task requests (User), Guard behavior: (User) is set to Enabled: Enabled, Automatically Deny | Medium |
| MP.JL.DOD365INT.307 | SecurityForm.19 | Outlook Security Mode (User): Configure Outlook object model prompt when sending mail (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.308 | SecurityForm.20 | Outlook Security Mode (User): Configure Outlook object model prompt when sending mail (User), Guard behavior: (User) is set to Enabled: Enabled, Automatically Deny | Medium |
| MP.JL.DOD365INT.309 | SecurityForm.21 | Outlook Security Mode (User): Display Level 1 attachments (User) is set to Enabled: Disabled | Medium |
| MP.JL.DOD365INT.310 | SecurityForm.22 | Outlook Security Mode (User): Do not allow Outlook object model scripts to run for public folders (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.311 | SecurityForm.23 | Outlook Security Mode (User): Do not allow Outlook object model scripts to run for shared folders (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.312 | SecurityForm.24 | Outlook Security Mode (User): Enable RPC encryption (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.313 | SecurityForm.25 | Outlook Security Mode (User): Include Internet in Safe Zones for Automatic Picture Download (User) is set to Enabled: Disabled | Medium |
| MP.JL.DOD365INT.314 | SecurityForm.26 | Outlook Security Mode (User): Minimum encryption settings (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.315 | SecurityForm.27 | Outlook Security Mode (User): Minimum encryption settings (User), Minimum key size (in bits): (User) is set to Enabled: Enabled, 168 or more | Medium |
| MP.JL.DOD365INT.316 | SecurityForm.28 | Outlook Security Mode (User): Outlook Security Policy: (User) is set to Enabled: Use Outlook Security Group Policy | Medium |
| MP.JL.DOD365INT.317 | SecurityForm.29 | Outlook Security Mode (User): Prevent users from customizing attachment security settings (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.318 | SecurityForm.30 | Outlook Security Mode (User): Remove file extensions blocked as Level 1 (User) is set to Enabled: Disabled | Medium |
| MP.JL.DOD365INT.319 | SecurityForm.31 | Outlook Security Mode (User): Remove file extensions blocked as Level 2 (User) is set to Enabled: Disabled | Medium |
| MP.JL.DOD365INT.320 | SecurityForm.32 | Outlook Security Mode (User): Retrieving CRLs (Certificate Revocation Lists) (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.321 | SecurityForm.33 | Outlook Security Mode (User): Retrieving CRLs (Certificate Revocation Lists) (User), user_vendor_msft_policy_config_outlk16v2~policy~l_microsoftofficeoutlook~l_security~l_cryptography~l_signaturestatusdialog_l_retrievingcrlscertificaterevocationlists_v2_l_empty31 is set to Enabled: Enabled, When online always retreive the CRL | Medium |
| MP.JL.DOD365INT.322 | SecurityForm.34 | Outlook Security Mode (User): Security setting for macros (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.323 | SecurityForm.35 | Outlook Security Mode (User): Security setting for macros (User), Security Level (User) is set to Enabled: Enabled, Warn for signed, disable unsigned, Never warn, disable all | Medium |
| MP.JL.DOD365INT.324 | SecurityForm.36 | Outlook Security Mode (User): Set Outlook object model custom actions execution prompt (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.325 | SecurityForm.37 | Outlook Security Mode (User): Set Outlook object model custom actions execution prompt (User), When executing a custom action: (User) is set to Enabled: Enabled, Automatically Deny | Medium |
| MP.JL.DOD365INT.326 | SecurityForm.38 | Outlook Security Mode (User): Signature Warning (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.327 | SecurityForm.39 | Outlook Security Mode (User): Signature Warning (User), Signature Warning (User) is set to Enabled: Enabled, Always warn about invalid signatures | Medium |
| MP.JL.DOD365INT.328 | SecurityForm.40 | Outlook Security Mode (User): Use Unicode format when dragging e-mail message to file system (User) is set to Enabled: Disabled | Medium |
| MP.JL.DOD365INT.329 | Security.22 | Run Programs (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.330 | Security.23 | Run Programs (User): user_vendor_msft_policy_config_ppt16v2~policy~l_microsoftofficepowerpoint~l_powerpointoptions~l_security_l_runprograms_l_empty is set to Enabled: disable (don't run any programs) | Medium |
| MP.JL.DOD365INT.331 | Security.24 | Scan encrypted macros in PowerPoint Open XML presentations (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.332 | Security.25 | Scan encrypted macros in PowerPoint Open XML presentations (User): user_vendor_msft_policy_config_ppt16v2~policy~l_microsoftofficepowerpoint~l_powerpointoptions~l_security_l_determinewhethertoforceencryptedppt_l_determinewhethertoforceencryptedpptdropid is set to Enabled: Scan encrypted macros (default) | Medium |
| MP.JL.DOD365INT.333 | TrustCenter.14 | Block macros from running in Office files from the Internet (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.334 | FileBlock.27 | PowerPoint 97-2003 presentations, shows, templates and add-in files (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.335 | FileBlock.28 | PowerPoint 97-2003 presentations, shows, templates and add-in files (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.336 | FileBlock.29 | Set default file block behavior (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.337 | FileBlock.30 | Set default file block behavior (User): user_vendor_msft_policy_config_ppt16v2~policy~l_microsoftofficepowerpoint~l_powerpointoptions~l_security~l_trustcenter~l_fileblocksettings_l_setdefaultfileblockbehavior_l_setdefaultfileblockbehaviordropid is set to Enabled: Blocked files are not opened | Medium |
| MP.JL.DOD365INT.338 | ProtectedView.8 | Do not open files from the Internet zone in Protected View (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.339 | ProtectedView.9 | Do not open files in unsafe locations in Protected View (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.340 | ProtectedView.10 | Set document behavior if file validation fails (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.341 | ProtectedView.11 | Set document behavior if file validation fails (User): user_vendor_msft_policy_config_ppt16v2~policy~l_microsoftofficepowerpoint~l_powerpointoptions~l_security~l_trustcenter~l_protectedview_l_setdocumentbehavioriffilevalidationfails_l_setdocumentbehavioriffilevalidationfailsdropid is set to Enabled: Open in Protected View, Block files | Medium |
| MP.JL.DOD365INT.342 | ProtectedView.12 | Set document behavior if file validation fails (User): Checked: Allow edit.  Unchecked: Do not allow edit. (User) is set to Enabled: False | Medium |
| MP.JL.DOD365INT.343 | ProtectedView.13 | Turn off Protected View for attachments opened from Outlook (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.344 | TrustCenter.15 | Require that application add-ins are signed by Trusted Publisher (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.345 | TrustCenter.16 | Require that application add-ins are signed by Trusted Publisher (User): Disable Trust Bar Notification for unsigned application add-ins and block them (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.346 | TrustedLocations.2 | Allow Trusted Locations on the network (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.347 | TrustCenter.17 | VBA Macro Notification Settings (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.348 | TrustCenter.18 | VBA Macro Notification Settings (User): user_vendor_msft_policy_config_ppt16v2~policy~l_microsoftofficepowerpoint~l_powerpointoptions~l_security~l_trustcenter_l_vbawarningspolicy_l_empty3 is set to Enabled: Disable all except digitally signed macros, Disable all without notification | Medium |
| MP.JL.DOD365INT.349 | Security.26 | Turn off file validation (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.350 | TrustCenter.19 | Allow Trusted Locations on the network (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.351 | TrustCenter.20 | Require that application add-ins are signed by Trusted Publisher (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.352 | TrustCenter.21 | Require that application add-ins are signed by Trusted Publisher (User): Disable Trust Bar Notification for unsigned application add-ins and block them (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.353 | TrustCenter.22 | VBA Macro Notification Settings (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.354 | TrustCenter.23 | VBA Macro Notification Settings (User): user_vendor_msft_policy_config_proj16v2~policy~l_proj~l_projectoptions~l_security~l_trustcenter_l_vbawarningspolicy_l_empty is set to Enabled: Disable all except digitally signed macros, Disable all without notification | Medium |
| MP.JL.DOD365INT.355 | Security.27 | Publisher Automation Security Level (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.356 | Security.28 | Publisher Automation Security Level (User): user_vendor_msft_policy_config_pub16v2~policy~l_microsoftofficepublisher~l_security_l_publisherautomationsecuritylevel_l_empty is set to Enabled: By UI (prompted), High (disabled) | Medium |
| MP.JL.DOD365INT.357 | TrustCenter.24 | Disable Trust Bar Notification for unsigned application add-ins and block them (User) (deprecated) is set to Disabled | Medium |
| MP.JL.DOD365INT.358 | TrustCenter.25 | Require that application add-ins are signed by Trusted Publisher (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.359 | TrustCenter.26 | Require that application add-ins are signed by Trusted Publisher (User): Disable Trust Bar Notification for unsigned application add-ins (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.360 | TrustCenter.27 | VBA Macro Notification Settings (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.361 | TrustCenter.28 | VBA Macro Notification Settings (User): user_vendor_msft_policy_config_pub16v2~policy~l_microsoftofficepublisher~l_security~l_trustcenter_l_vbawarningspolicy_l_empty0 is set to Enabled: Disable all except digitally signed macros, Disable all without notification | Medium |
| MP.JL.DOD365INT.362 | TrustCenter.29 | Allow Trusted Locations on the network (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.363 | TrustCenter.30 | Block macros from running in Office files from the Internet (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.364 | FileBlock.31 | Visio 2000-2002 Binary Drawings, Templates and Stencils (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.365 | FileBlock.32 | Visio 2000-2002 Binary Drawings, Templates and Stencils (User): File block setting: (User) is set to Enabled: Open/Save blocked | Medium |
| MP.JL.DOD365INT.366 | FileBlock.33 | Visio 2003-2010 Binary Drawings, Templates and Stencils (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.367 | FileBlock.34 | Visio 2003-2010 Binary Drawings, Templates and Stencils (User): File block setting: (User) is set to Enabled: Open/Save blocked | Medium |
| MP.JL.DOD365INT.368 | FileBlock.35 | Visio 5.0 or earlier Binary Drawings, Templates and Stencils (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.369 | FileBlock.36 | Visio 5.0 or earlier Binary Drawings, Templates and Stencils (User): File block setting: (User) is set to Enabled: Open/Save blocked | Medium |
| MP.JL.DOD365INT.370 | TrustCenter.31 | Require that application add-ins are signed by Trusted Publisher (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.371 | TrustCenter.32 | Require that application add-ins are signed by Trusted Publisher (User): Disable Trust Bar Notification for unsigned application add-ins and block them (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.372 | TrustCenter.33 | VBA Macro Notification Settings (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.373 | TrustCenter.34 | VBA Macro Notification Settings (User): user_vendor_msft_policy_config_visio16v2~policy~l_microsoftvisio~l_visiooptions~l_security~l_trustcenter_l_vbawarningspolicy_l_empty is set to Enabled: Disable all except digitally signed macros, Disable all without notification | Medium |
| MP.JL.DOD365INT.374 | TrustCenter.35 | Block macros from running in Office files from the Internet (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.375 | FileBlock.37 | Set default file block behavior (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.376 | FileBlock.38 | Set default file block behavior (User): user_vendor_msft_policy_config_word16v2~policy~l_microsoftofficeword~l_wordoptions~l_security~l_trustcenter~l_fileblocksettings_l_setdefaultfileblockbehavior_l_setdefaultfileblockbehaviordropid is set to Enabled: Blocked files are not opened | Medium |
| MP.JL.DOD365INT.377 | FileBlock.39 | Word 2 and earlier binary documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.378 | FileBlock.40 | Word 2 and earlier binary documents and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.379 | FileBlock.41 | Word 2000 binary documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.380 | FileBlock.42 | Word 2000 binary documents and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.381 | FileBlock.43 | Word 2003 and plain XML documents (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.382 | FileBlock.44 | Word 2003 and plain XML documents (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.383 | FileBlock.45 | Word 2003 binary documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.384 | FileBlock.46 | Word 2003 binary documents and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.385 | FileBlock.47 | Word 2007 and later binary documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.386 | FileBlock.48 | Word 2007 and later binary documents and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.387 | FileBlock.49 | Word 6.0 binary documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.388 | FileBlock.50 | Word 6.0 binary documents and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.389 | FileBlock.51 | Word 95 binary documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.390 | FileBlock.52 | Word 95 binary documents and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.391 | FileBlock.53 | Word 97 binary documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.392 | FileBlock.54 | Word 97 binary documents and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.393 | FileBlock.55 | Word XP binary documents and templates (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.394 | FileBlock.56 | Word XP binary documents and templates (User): File block setting: (User) is set to Enabled: Open/Save blocked, use open policy, Block | Medium |
| MP.JL.DOD365INT.395 | ProtectedView.14 | Do not open files from the Internet zone in Protected View (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.396 | ProtectedView.15 | Do not open files in unsafe locations in Protected View (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.397 | ProtectedView.16 | Set document behavior if file validation fails (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.398 | ProtectedView.17 | Set document behavior if file validation fails (User): user_vendor_msft_policy_config_word16v2~policy~l_microsoftofficeword~l_wordoptions~l_security~l_trustcenter~l_protectedview_l_setdocumentbehavioriffilevalidationfails_l_setdocumentbehavioriffilevalidationfailsdropid is set to Enabled: Open in Protected View, Block files | Medium |
| MP.JL.DOD365INT.399 | ProtectedView.18 | Set document behavior if file validation fails (User): Checked: Allow edit.  Unchecked: Do not allow edit. (User) is set to Enabled: False | Medium |
| MP.JL.DOD365INT.400 | ProtectedView.19 | Turn off Protected View for attachments opened from Outlook (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.401 | TrustCenter.36 | Require that application add-ins are signed by Trusted Publisher (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.402 | TrustCenter.37 | Require that application add-ins are signed by Trusted Publisher (User): Disable Trust Bar Notification for unsigned application add-ins and block them (User) is set to Enabled: Enabled | Medium |
| MP.JL.DOD365INT.403 | TrustCenter.38 | Scan encrypted macros in Word Open XML documents (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.404 | TrustCenter.39 | Scan encrypted macros in Word Open XML documents (User): user_vendor_msft_policy_config_word16v2~policy~l_microsoftofficeword~l_wordoptions~l_security~l_trustcenter_l_determinewhethertoforceencryptedword_l_determinewhethertoforceencryptedworddropid is set to Enabled: Scan encrypted macros (default) | Medium |
| MP.JL.DOD365INT.405 | TrustedLocations.3 | Allow Trusted Locations on the network (User) is set to Disabled | Medium |
| MP.JL.DOD365INT.406 | TrustCenter.40 | VBA Macro Notification Settings (User) is set to Enabled | Medium |
| MP.JL.DOD365INT.407 | TrustCenter.41 | VBA Macro Notification Settings (User): user_vendor_msft_policy_config_word16v2~policy~l_microsoftofficeword~l_wordoptions~l_security~l_trustcenter_l_vbawarningspolicy_l_empty19 is set to Enabled: Disable all except digitally signed macros, Disable all without notification | Medium |
| MP.JL.DOD365INT.408 | Security.29 | Turn off file validation (User) is set to Disabled | Medium |
