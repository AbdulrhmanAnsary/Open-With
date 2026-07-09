function Resolve-Targets {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string[]]$RawTargets, # Raw target paths or wildcard patterns provided by the user.

        [Parameter(Mandatory=$true)]
        [string]$SearchRoot # The base directory for resolving relative paths and wildcards.
    )
    Write-Verbose "Resolving raw targets '$($RawTargets -join ', ')'."
    $resolvedPaths = @()
    foreach ($target in $RawTargets) {
        try {
            # Determine the full path to use for Get-ChildItem.
            # If the target is already an absolute path, use it as is.
            # Otherwise, join it with the SearchRoot to form a full path.
            $fullPath = if ([System.IO.Path]::IsPathRooted($target)) {
                $target
            } else {
                Join-Path $SearchRoot $target
            }

            # Use Get-ChildItem to resolve both files and directories matching the pattern.
            # This handles wildcards and direct paths (absolute or relative to SearchRoot) effectively.
            # -LiteralPath is not used here because we want wildcard expansion.
            $items = Get-ChildItem -Path $fullPath -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName

            if ($items) {
                $resolvedPaths += $items
            } else {
                Write-Warning "No items found for target '$target' in '$SearchRoot'."
            }
        }
        catch {
            # Catch any errors during path resolution and warn the user.
            Write-Warning "Could not resolve target '$target': $($_.Exception.Message)"
        }
    }
    # Filter out any null entries that might have resulted from unresolved targets.
    return $resolvedPaths | Where-Object { $_ -ne $null }
}
