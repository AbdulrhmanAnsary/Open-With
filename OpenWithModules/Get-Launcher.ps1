# Import Prefer-Exe function
. "$PSScriptRoot\Prefer-Exe.ps1"

function Get-Launcher {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$LauncherName # The name of the application to find (e.g., 'notepad', 'mpv').
    )
    try {
        # Attempt to find all possible paths for the launcher application.
        # Get-Command -All returns all commands with the specified name, including different extensions.
        $launcherCommands = Get-Command $LauncherName -All -ErrorAction Stop
        
        # Extract all paths from the found commands.
        $launcherPaths = $launcherCommands | Select-Object -ExpandProperty Path

        Write-Verbose "Found potential launcher paths for '$LauncherName': $($launcherPaths -join ', ')"

        # Use Prefer-Exe to select the .exe version if available, otherwise the first found path.
        $preferredLauncherPath = Prefer-Exe -Paths $launcherPaths

        if (-not $preferredLauncherPath) {
            throw "No suitable launcher found for '$LauncherName'."
        }

        Write-Verbose "Preferred launcher path for '$LauncherName': '$preferredLauncherPath'."
        return $preferredLauncherPath
    }
    catch {
        # If the launcher is not found, write an error message and return null.
        Write-Error "Launcher application '$LauncherName' not found. Please ensure it's installed and in your PATH." -ErrorId 'LauncherNotFound'
        return $null
    }
}
