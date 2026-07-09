function Start-Launcher {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$LauncherPath, # The full path to the launcher application.

        [Parameter(Mandatory=$true)]
        [string[]]$FilePaths # An array of file paths to open with the launcher.
    )
    Write-Verbose "Starting launcher '$LauncherPath' with files: $($FilePaths -join ', ')"
    try {
        # Pass all files as arguments to the launcher. Start-Process handles quoting of paths with spaces automatically.
        # Using @($FilePaths) ensures that $FilePaths is always treated as an array, even if it contains only one item.
        Start-Process -FilePath $LauncherPath -ArgumentList @($FilePaths)
        Write-Host "Successfully launched '$LauncherPath' with $($FilePaths.Count) files."
    }
    catch {
        # Catch and report any errors that occur during the launch process.
        Write-Error "Failed to launch '$LauncherPath' with files. Error: $($_.Exception.Message)" -ErrorId 'LauncherStartFailed'
    }
}
