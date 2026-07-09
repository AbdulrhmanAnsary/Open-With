Describe "Validate-Targets" {
    BeforeAll {
        . "$PSScriptRoot\..\OpenWithModules\Validate-Targets.ps1"
    }

    It "Should return only existing file paths" {
        Mock Test-Path {
            param($Path)
            return $Path -eq "C:\existing\file1.txt" -or $Path -eq "C:\existing\file3.txt"
        }
        $paths = @("C:\existing\file1.txt", "C:\nonexistent\file2.txt", "C:\existing\file3.txt")
        $valid = Validate-Targets -FilePaths $paths
        $valid | Should Be @("C:\existing\file1.txt", "C:\existing\file3.txt")
    }

    It "Should return an empty array if no paths exist" {
        Mock Test-Path { return $false }
        $paths = @("C:\nonexistent\file1.txt", "C:\nonexistent\file2.txt")
        $valid = Validate-Targets -FilePaths $paths
        $valid | Should Be @()
    }

    It "Should handle an empty input array" {
        $paths = @()
        $valid = Validate-Targets -FilePaths $paths
        $valid | Should Be @()
    }

    It "Should return all paths if all exist" {
        Mock Test-Path { return $true }
        $paths = @("C:\existing\file1.txt", "C:\existing\file2.txt")
        $valid = Validate-Targets -FilePaths $paths
        $valid | Should Be @("C:\existing\file1.txt", "C:\existing\file2.txt")
    }
}
