function Validate-Targets {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string[]]$FilePaths # A list of file paths to be validated.
    )
    Write-Verbose "Validating target file paths."
    $validFiles = @()
    foreach ($file in $FilePaths) {
        # Check if the file actually exists and is a file (not a directory).
        if (Test-Path $file -PathType Leaf) {
            $validFiles += $file
        } else {
            # If a file is not found or is not a valid file, warn the user.
            Write-Warning "File '$file' does not exist or is not accessible. Skipping."
        }
    }
    # If no valid files are found after checking all paths, throw an error.
    if ($validFiles.Count -eq 0) {
        Write-Error "No valid files found to open." -ErrorId 'NoValidFiles'
        return $null
    }
    return $validFiles
}
