function Show-Usage {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$ScriptPath # The full path to the script for which to display help.
    )

    # Displays the full help documentation for the script specified by $ScriptPath.
    # This function is called when there's an error or invalid input.
    Get-Help $ScriptPath -Full
}
