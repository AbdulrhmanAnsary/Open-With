function Prefer-Exe {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string[]]$Paths # A list of potential executable paths.
    )
    Write-Verbose "Prioritizing .exe files from paths: $($Paths -join ", ")"

    # If no paths are provided, return null to avoid errors.
    if ($Paths.Count -eq 0) {
        Write-Verbose "No paths provided to Prefer-Exe, returning null."
        return $null
    }

    $exePath = $Paths | Where-Object { $_ -like "*.exe" } | Select-Object -First 1
    if ($exePath) {
        Write-Verbose "Found .exe path: $exePath"
        return $exePath
    }

    # If no .exe is found, return the first path (original behavior) if it exists.
    Write-Verbose "No .exe found, returning first path: $($Paths[0])"
    return $Paths[0]
}
