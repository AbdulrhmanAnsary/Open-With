function Expand-Directories {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string[]]$Paths, # A list of paths, which can include files or directories.

        [switch]$RecurseSwitch # If present, recursively search subdirectories.
    )
    Write-Verbose "Expanding directories for paths: $($Paths -join ", ")"
    $expandedFiles = @()
    foreach ($path in $Paths) {
        # Check if the current path is a directory.
        if (Test-Path $path -PathType Container) {
            Write-Verbose "Path \'$path\' is a directory. Expanding..."
            $gciParams = @{ Path = $path }
            # If -RecurseSwitch is provided, add the Recurse parameter to Get-ChildItem.
            if ($RecurseSwitch) {
                $gciParams.Recurse = $true
            }
            # Get all non-container (file) items within the directory, optionally recursively.
            $expandedFiles += (Get-ChildItem @gciParams | Where-Object { -not $_.PSIsContainer } | Select-Object -ExpandProperty FullName)
        }
        # Check if the current path is a file.
        elseif (Test-Path $path -PathType Leaf) {
            Write-Verbose "Path \'$path\' is a file. Adding directly."
            $expandedFiles += $path
        }
        # If the path is neither a file nor a directory, warn and skip.
        else {
            Write-Warning "Path \'$path\' does not exist or is not a file/directory. Skipping."
        }
    }
    return $expandedFiles
}
