# Open-With.ps1

<#
.SYNOPSIS
Opens files or folders with a specified application, supporting wildcards and directory expansion.

.DESCRIPTION
This script provides a flexible way to open one or more files or the contents of directories
using a designated application. It handles various input types, including single files,
multiple files, directories, and wildcard patterns. The script ensures clean execution
by resolving paths, expanding directories into their constituent files, and validating
inputs before invoking the launcher application.

.PARAMETER Launcher
The application to use for opening the specified targets (e.g., 'notepad', 'mpv', 'vlc').
This parameter is mandatory.

.PARAMETER Targets
One or more file paths, directory paths, or wildcard patterns to be opened.
Supports absolute and relative paths, as well as names with spaces and Unicode characters.

.PARAMETER Recurse
When specified, directories provided in 'Targets' will be recursively searched for files.
If omitted, only files directly within the specified directories will be considered.

.EXAMPLE
Open-With -Launcher mpv -Targets m*
Description: Opens all files starting with 'm' in the current directory using mpv.

.EXAMPLE
Open-With -Launcher notepad -Targets *.txt
Description: Opens all text files in the current directory with Notepad.

.EXAMPLE
Open-With -Launcher vlc -Targets 'C:\Users\Public\Videos\Movies'
Description: Opens all supported video files within the 'Movies' directory using VLC.

.EXAMPLE
Open-With -Launcher mpv -Targets Music Videos -Recurse
Description: Opens all media files in 'Music' and 'Videos' directories and their subdirectories using mpv.

.NOTES
This script is designed with Clean Code principles, modularity, and robust error handling.
It includes functions for usage display, launcher validation, target resolution, directory
expansion, duplicate removal, target validation, and launcher invocation.
#>
#Requires -Version 5.1

# Define script parameters using CmdletBinding for advanced PowerShell function features.
[CmdletBinding(DefaultParameterSetName='Default')]
param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$Launcher, # The application name to launch.

    [Parameter(Mandatory=$true, Position=1, ValueFromPipeline=$true, ValueFromPipelineByPropertyName=$true)]
    [string[]]$Targets, # An array of target paths (files, folders, or wildcards).

    [switch]$Recurse # A switch parameter to enable recursive directory expansion.
)

# Import all helper functions from the OpenWithModules directory.
# Each dot-sourcing command loads a function into the current scope.
. "$PSScriptRoot\OpenWithModules\Show-Usage.ps1"
. "$PSScriptRoot\OpenWithModules\Get-Launcher.ps1"
# Resolve-SearchRoot.ps1 is no longer needed as path resolution is handled within Resolve-Targets.
. "$PSScriptRoot\OpenWithModules\Resolve-Targets.ps1"
. "$PSScriptRoot\OpenWithModules\Expand-Directories.ps1"
. "$PSScriptRoot\OpenWithModules\Remove-Duplicates.ps1"
. "$PSScriptRoot\OpenWithModules\Validate-Targets.ps1"
. "$PSScriptRoot\OpenWithModules\Start-Launcher.ps1"

#region Main Execution

try {
    # Step 1: Validate the provided launcher application.
    # Get-Launcher function returns the full path of the executable or null if not found.
    $launcherFullPath = Get-Launcher -LauncherName $Launcher
    Write-Verbose "launcherFullPath: $launcherFullPath"
    if (-not $launcherFullPath) {
        Show-Usage -ScriptPath $PSCommandPath # Display usage instructions if launcher is not found.
        exit 1 # Exit script with an error code.
    }

    # Step 2: Resolve raw targets, including expanding wildcards and handling absolute/relative paths.
    # The SearchRoot is now implicitly the current directory for relative paths within Resolve-Targets.
    $resolvedTargets = Resolve-Targets -RawTargets $Targets -SearchRoot $pwd.Path
    Write-Verbose "resolvedTargets: $resolvedTargets"
    if (-not $resolvedTargets) {
        Show-Usage -ScriptPath $PSCommandPath # Display usage if no targets are resolved.
        exit 1
    }

    # Step 3: Expand any directories in the resolved targets into a list of files.
    # The -Recurse switch is passed based on user input.
    $expandedFiles = Expand-Directories -Paths $resolvedTargets -RecurseSwitch:$Recurse
    Write-Verbose "expandedFiles: $expandedFiles"
    if (-not $expandedFiles) {
        Show-Usage -ScriptPath $PSCommandPath # Display usage if no files are found after expansion.
        exit 1
    }

    # Step 4: Remove any duplicate file paths from the list.
    $uniqueFiles = Remove-Duplicates -Paths $expandedFiles
    Write-Verbose "uniqueFiles: $uniqueFiles"

    # Step 5: Validate that the final list of files actually exists and is accessible.
    $finalFilesToOpen = Validate-Targets -FilePaths $uniqueFiles
    
    # Start Delete me
    Write-Host "DEBUG FILES:"
    $finalFilesToOpen | ForEach-Object {
      Write-Host "[$_]"
    }
    # End Delete me

    Write-Verbose "finalFilesToOpen: $finalFilesToOpen"
    if (-not $finalFilesToOpen) {
        Show-Usage -ScriptPath $PSCommandPath # Display usage if no valid files remain.
        exit 1
    }

    # Step 6: Start the launcher application with the validated list of files.
    Start-Launcher -LauncherPath $launcherFullPath -FilePaths $finalFilesToOpen
}
catch {
    # Catch any unexpected errors during script execution and display a generic error message.
    Write-Error "An unexpected error occurred: $($_.Exception.Message)" -ErrorId 'ScriptExecutionError'
    Show-Usage -ScriptPath $PSCommandPath # Display usage for context.
    exit 1
}

#endregion
