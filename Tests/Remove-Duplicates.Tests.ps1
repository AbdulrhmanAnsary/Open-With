Describe "Remove-Duplicates" {
    BeforeAll {
        . "$PSScriptRoot\..\OpenWithModules\Remove-Duplicates.ps1"
    }

    It "Should remove duplicate paths" {
        $paths = @("C:\file1.txt", "C:\file2.txt", "C:\file1.txt", "C:\file3.txt")
        $unique = Remove-Duplicates -Paths $paths
        $unique | Should Be @("C:\file1.txt", "C:\file2.txt", "C:\file3.txt")
    }

    It "Should return the same paths if no duplicates exist" {
        $paths = @("C:\file1.txt", "C:\file2.txt", "C:\file3.txt")
        $unique = Remove-Duplicates -Paths $paths
        $unique | Should Be @("C:\file1.txt", "C:\file2.txt", "C:\file3.txt")
    }

    It "Should handle an empty array" {
        $paths = @()
        $unique = Remove-Duplicates -Paths $paths
        $unique | Should Be @()
    }

    It "Should handle an array with only duplicates" {
        $paths = @("C:\file1.txt", "C:\file1.txt", "C:\file1.txt")
        $unique = Remove-Duplicates -Paths $paths
        $unique | Should Be @("C:\file1.txt")
    }
}
