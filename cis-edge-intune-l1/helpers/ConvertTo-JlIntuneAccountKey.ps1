# Copied from shared/helpers/ConvertTo-JlIntuneAccountKey.ps1 by tools/Sync-Helpers.ps1. Do not edit here.
function ConvertTo-JlIntuneAccountKey {
    <#
    .SYNOPSIS
        A comparison key for an account in a user right. A well-known account gives its SID whether it is written as a
        name (BUILTIN\Administrators) or as a SID (*S-1-5-32-544); any other text gives itself in lower case.
    .DESCRIPTION
        User rights hold accounts as names or as SIDs, and a policy built from a Microsoft baseline uses SIDs. Compare
        the keys of two values to treat both forms alike. Only the well-known accounts in the table below are mapped;
        a domain or custom account is not translated, so it matches only when written the same way.
    #>
    [CmdletBinding()]
    [OutputType([string])]
    param([AllowNull()] [AllowEmptyString()] [string] $Text)

    if ($null -eq $script:JlIntuneAccountSid) {
        $script:JlIntuneAccountSid = @{
            'builtin\administrators'                                        = 'S-1-5-32-544'
            'administrators'                                                = 'S-1-5-32-544'
            'builtin\users'                                                 = 'S-1-5-32-545'
            'users'                                                         = 'S-1-5-32-545'
            'builtin\guests'                                                = 'S-1-5-32-546'
            'guests'                                                        = 'S-1-5-32-546'
            'builtin\power users'                                           = 'S-1-5-32-547'
            'builtin\backup operators'                                      = 'S-1-5-32-551'
            'backup operators'                                              = 'S-1-5-32-551'
            'builtin\remote desktop users'                                  = 'S-1-5-32-555'
            'remote desktop users'                                          = 'S-1-5-32-555'
            'nt authority\local account'                                    = 'S-1-5-113'
            'local account'                                                 = 'S-1-5-113'
            'nt authority\local account and member of administrators group' = 'S-1-5-114'
            'local account and member of administrators group'              = 'S-1-5-114'
            'nt authority\local service'                                    = 'S-1-5-19'
            'local service'                                                 = 'S-1-5-19'
            'nt authority\network service'                                  = 'S-1-5-20'
            'network service'                                               = 'S-1-5-20'
            'nt authority\service'                                          = 'S-1-5-6'
            'service'                                                       = 'S-1-5-6'
            'nt authority\network'                                          = 'S-1-5-2'
            'nt authority\authenticated users'                              = 'S-1-5-11'
            'authenticated users'                                           = 'S-1-5-11'
            'everyone'                                                      = 'S-1-1-0'
        }
    }

    $value = "$Text"
    $lookup = $value.Trim().TrimStart('*').ToLowerInvariant()
    if ($lookup -match '^s-1-') { return $lookup.ToUpperInvariant() }
    if ($script:JlIntuneAccountSid.ContainsKey($lookup)) { return $script:JlIntuneAccountSid[$lookup] }
    $value.ToLowerInvariant()
}
