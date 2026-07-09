function Get-Launcher {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$LauncherName # The name of the application to find (e.g., 'notepad', 'mpv').
    )
    try {
        # Attempt to find the full path of the launcher application.
        # Get-Command will throw an error if the application is not found.
        $launcherPath = (Get-Command $LauncherName -ErrorAction Stop).Path
        Write-Verbose "Launcher '$LauncherName' found at '$launcherPath'."
        return $launcherPath
    }
    catch {
        # If the launcher is not found, write an error message and return null.
        Write-Error "Launcher application '$LauncherName' not found. Please ensure it's installed and in your PATH." -ErrorId 'LauncherNotFound'
        return $null
    }
}
