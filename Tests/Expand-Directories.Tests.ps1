Describe "Expand-Directories" {
    BeforeAll {
        . "$PSScriptRoot\..\OpenWithModules\Expand-Directories.ps1"
    }

    Context "Handling files and directories" {
        It "Should return a file path if a file is provided" {
            Mock Test-Path { param($Path, $PathType) return $Path -eq "C:\test\file.txt" -and $PathType -eq "Leaf" }
            $expanded = Expand-Directories -Paths @("C:\test\file.txt")
            $expanded | Should Be @("C:\test\file.txt")
        }

        It "Should expand a directory into its files without recursion" {
            Mock Test-Path { param($Path, $PathType) return $Path -eq "C:\test\folder" -and $PathType -eq "Container" }
            Mock Get-ChildItem {
                param($Path)
                if ($Path -eq "C:\test\folder") {
                    return @(
                        [PSCustomObject]@{ FullName = "C:\test\folder\file1.txt"; PSIsContainer = $false },
                        [PSCustomObject]@{ FullName = "C:\test\folder\file2.txt"; PSIsContainer = $false },
                        [PSCustomObject]@{ FullName = "C:\test\folder\subfolder"; PSIsContainer = $true }
                    )
                }
            }
            $expanded = Expand-Directories -Paths @("C:\test\folder")
            $expanded | Should Be @("C:\test\folder\file1.txt", "C:\test\folder\file2.txt")
        }

        It "Should expand a directory into its files with recursion" {
            Mock Test-Path { param($Path, $PathType) return $Path -eq "C:\test\folder" -and $PathType -eq "Container" }
            Mock Get-ChildItem {
                param($Path, $Recurse)
                if ($Path -eq "C:\test\folder" -and $Recurse) {
                    return @(
                        [PSCustomObject]@{ FullName = "C:\test\folder\file1.txt"; PSIsContainer = $false },
                        [PSCustomObject]@{ FullName = "C:\test\folder\subfolder\file3.txt"; PSIsContainer = $false }
                    )
                }
            }
            $expanded = Expand-Directories -Paths @("C:\test\folder") -RecurseSwitch
            $expanded | Should Be @("C:\test\folder\file1.txt", "C:\test\folder\subfolder\file3.txt")
        }

        It "Should return an empty array for non-existent paths" {
            Mock Test-Path { return $false }
            $expanded = Expand-Directories -Paths @("C:\nonexistent")
            $expanded | Should Be @()
        }

        It "Should handle a mix of files and directories" {
            Mock Test-Path {
                param($Path, $PathType)
                if ($Path -eq "C:\file.txt") { return $PathType -eq "Leaf" }
                if ($Path -eq "C:\folder") { return $PathType -eq "Container" }
                return $false
            }
            Mock Get-ChildItem {
                param($Path)
                if ($Path -eq "C:\folder") {
                    return @(
                        [PSCustomObject]@{ FullName = "C:\folder\file_in_folder.txt"; PSIsContainer = $false }
                    )
                }
            }
            $expanded = Expand-Directories -Paths @("C:\file.txt", "C:\folder")
            $expanded | Should Be @("C:\file.txt", "C:\folder\file_in_folder.txt")
        }
    }
}
