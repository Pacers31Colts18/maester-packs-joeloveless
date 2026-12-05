function Test-JLTurnOnVirtualizationBasedSecurityKernelModeHardwareEnforcedStackProtection {
    [MaesterTest(
        Id           = 'MP.JL.ASDW11INT.011',
        Title        = 'Turn On Virtualization Based Security: Kernel-mode Hardware-enforced Stack Protection is set to Enabled in enforcement mode',
        Product      = 'Intune',
        Feature      = 'Device configuration',
        Area         = 'Device Guard',
        ResourceType = 'Policy',
        Severity     = 'High',
        Control      = 'asd-win11int:CredentialProtection.4.7',
        Service      = 'Graph',
        License      = 'INTUNE_A',
        Permission   = 'Graph:Scope:DeviceManagementConfiguration.Read.All',
        Author       = 'Pacers31Colts18'
    )]
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        # Why the pack can't check this recommendation; the report shows it as the skip reason.
        [string] $SkipReason = 'The Intune settings catalog has no setting for Kernel-mode Hardware-enforced Stack Protection, so a test of policy cannot see it; check it on the devices'
    )

    Add-MtTestResultDetail -SkippedBecause Custom -SkippedCustomReason $SkipReason
    return $null
}
