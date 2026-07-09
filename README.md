# Open-With PowerShell Script

## Overview

`Open-With` is a powerful and flexible PowerShell script designed to open files and folders with a specified application. It supports various input types, including single files, multiple files, directories, and wildcard patterns. The script ensures robust handling of paths, including those with spaces and special characters, and intelligently resolves the correct executable for the specified launcher.

This project adheres to Clean Code principles, modularity, and robust error handling, making it a reliable and maintainable tool for your PowerShell toolkit.

## Features

-   **Flexible Target Handling:** Opens single files, multiple files, directories, and wildcard patterns.
-   **Smart Launcher Resolution:** Prioritizes `.exe` files for launchers to ensure GUI applications open correctly.
-   **Path Robustness:** Handles absolute and relative paths, as well as paths containing spaces and Unicode characters.
-   **Directory Expansion:** Recursively expands directories to include all contained files.
-   **Duplicate Removal:** Automatically removes duplicate file paths from the target list.
-   **Modular Design:** Organized into independent functions for easy maintenance and readability.
-   **Clear Usage Instructions:** Provides detailed help documentation.

## Installation

1.  **Download:** Download the `Open-With` project from [GitHub Repository Link (to be added)].
2.  **Extract:** Extract the contents of the ZIP file to a desired location (e.g., `C:\Scripts\Open-With`).
3.  **Unblock Files:** PowerShell might block files downloaded from the internet. To unblock them, open PowerShell as Administrator and run:
    ```powershell
    Get-ChildItem -Path 'C:\Scripts\Open-With' -Recurse | Unblock-File
    ```
    (Adjust the path to where you extracted the script).
4.  **Add to PATH (Optional but Recommended):** To run `Open-With` from any directory, add its location to your system's PATH environment variable. You can do this temporarily in your current PowerShell session:
    ```powershell
    $env:Path += ";C:\Scripts\Open-With"
    ```
    Or permanently (requires Administrator privileges):
    ```powershell
    [Environment]::SetEnvironmentVariable("Path", $env:Path + ";C:\Scripts\Open-With", "Machine")
    ```

## Usage

To use the script, navigate to its directory or ensure it's in your PATH. Then, invoke it with the `-Launcher` and `-Targets` parameters.

```powershell
Open-With -Launcher <ApplicationName> -Targets <FileOrFolderPath(s)> [-Recurse]
```

### Parameters

-   **`-Launcher <ApplicationName>`** (Mandatory):
    The name of the application to use for opening the specified targets (e.g., `'notepad'`, `'mpv'`, `'vlc'`). The script will attempt to find the full path of the executable.

-   **`-Targets <FileOrFolderPath(s)>`** (Mandatory):
    One or more file paths, directory paths, or wildcard patterns to be opened. Supports absolute and relative paths, as well as names with spaces and Unicode characters.

-   **`-Recurse`** (Switch):
    When specified, directories provided in `Targets` will be recursively searched for files. If omitted, only files directly within the specified directories will be considered.

### Examples

1.  **Open all `.txt` files in the current directory with Notepad:**
    ```powershell
    Open-With -Launcher notepad -Targets *.txt
    ```

2.  **Open all media files starting with 'm' in the current directory using mpv:**
    ```powershell
    Open-With -Launcher mpv -Targets m*
    ```

3.  **Open all supported video files within a specific directory using VLC:**
    ```powershell
    Open-With -Launcher vlc -Targets 'C:\Users\Public\Videos\Movies'
    ```

4.  **Open all media files in 'Music' and 'Videos' directories and their subdirectories using mpv:**
    ```powershell
    Open-With -Launcher mpv -Targets Music, Videos -Recurse
    ```

5.  **Display full help documentation for the script:**
    ```powershell
    Get-Help Open-With.ps1 -Full
    ```

## Project Structure

```
Open-With/
├── Open-With.ps1
└── OpenWithModules/
    ├── Show-Usage.ps1
    ├── Get-Launcher.ps1
    ├── Prefer-Exe.ps1
    ├── Resolve-Targets.ps1
    ├── Expand-Directories.ps1
    ├── Remove-Duplicates.ps1
    ├── Validate-Targets.ps1
    └── Start-Launcher.ps1
```

## Contributing

Contributions are welcome! Please feel free to open issues or submit pull requests on the GitHub repository.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Acknowledgements

Special thanks to the community for valuable feedback and insights during the development of this script.
