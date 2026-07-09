function Start-Launcher {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$LauncherPath,

        [Parameter(Mandatory)]
        [string[]]$FilePaths
    )

    Write-Verbose "Starting launcher '$LauncherPath'"

    try {
        $arguments = foreach ($file in $FilePaths) {
            "`"$file`""
        }

        Write-Verbose "Arguments:"
        $arguments | ForEach-Object {
            Write-Verbose "  $_"
        }

        Start-Process `
            -FilePath $LauncherPath `
            -ArgumentList $arguments `
            -NoNewWindow

        Write-Host "Successfully launched '$LauncherPath' with $($FilePaths.Count) file(s)."
    }
    catch {
        Write-Error "Failed to launch '$LauncherPath'. $($_.Exception.Message)" -ErrorId 'LauncherStartFailed'
    }
}