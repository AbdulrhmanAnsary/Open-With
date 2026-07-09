function Show-Usage {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$ScriptPath
    )

    Get-Help -Full $ScriptPath
}