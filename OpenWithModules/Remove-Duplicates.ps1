function Remove-Duplicates {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string[]]$Paths # A list of file paths that may contain duplicates.
    )
    Write-Verbose "Removing duplicates from paths."
    # Use Select-Object -Unique to remove duplicate entries from the array, preserving order.
    return $Paths | Select-Object -Unique
}
