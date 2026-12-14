#### Description

DoD Microsoft Edge STIG, recommendation MicrosoftEdge.30.

The test passes when an assigned settings catalog policy for Windows sets **Microsoft Edge > Configure the default paste format of URLs copied from Microsoft Edge, and determine if additional formats will be available to users** to **Enabled**, with **Configure the default paste format of URLs copied from Microsoft Edge, and determine if additional formats will be available to users (Device)** set to **The plain URL without any extra information, such as the page's title. This is the recommended option when this policy is configured. For more information, see the description.** in the same policy, and no other assigned policy sets it to something else.

#### Remediation action

1. In the [Microsoft Intune admin center](https://intune.microsoft.com), go to **Devices** > **Configuration** and open
   (or create) a settings catalog policy for Windows 10 and later.
2. Add **Microsoft Edge** > **Configure the default paste format of URLs copied from Microsoft Edge, and determine if additional formats will be available to users** and set it to **Enabled**, then set **Configure the default paste format of URLs copied from Microsoft Edge, and determine if additional formats will be available to users (Device)** to **The plain URL without any extra information, such as the page's title. This is the recommended option when this policy is configured. For more information, see the description.**.
3. Assign the policy to your Windows devices, and remove any other assigned policy that sets it to something else.

<!--- Results --->
%TestResult%
