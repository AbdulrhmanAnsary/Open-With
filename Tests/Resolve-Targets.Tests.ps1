Describe "Resolve-Targets" {
    BeforeAll {
        . "$PSScriptRoot\..\OpenWithModules\Resolve-Targets.ps1"
    }

    Context "Handling various target types" {
        It "Should resolve a single absolute file path" {
            Mock Get-ChildItem { param($Path, $ErrorAction) return "C:\test\file.txt" }
            $resolved = Resolve-Targets -RawTargets @("C:\test\file.txt") -SearchRoot "C:\"
            $resolved | Should Be @("C:\test\file.txt")
        }

        It "Should resolve a single relative file path" {
            Mock Get-ChildItem { param($Path, $ErrorAction) return "C:\root\file.txt" }
            $resolved = Resolve-Targets -RawTargets @("file.txt") -SearchRoot "C:\root"
            $resolved | Should Be @("C:\root\file.txt")
        }

        It "Should resolve a wildcard pattern in the current directory" {
            Mock Get-ChildItem { param($Path, $ErrorAction) return @("C:\root\file1.txt", "C:\root\file2.txt") }
            $resolved = Resolve-Targets -RawTargets @("*.txt") -SearchRoot "C:\root"
            $resolved | Should Be @("C:\root\file1.txt", "C:\root\file2.txt")
        }

        It "Should resolve a wildcard pattern in an absolute path" {
            Mock Get-ChildItem { param($Path, $ErrorAction) return @("C:\test\data\file1.log", "C:\test\data\file2.log") }
            $resolved = Resolve-Targets -RawTargets @("C:\test\data\*.log") -SearchRoot "C:\"
            $resolved | Should Be @("C:\test\data\file1.log", "C:\test\data\file2.log")
        }

        It "Should resolve a directory path" {
            Mock Get-ChildItem { param($Path, $ErrorAction) return "C:\test\folder" }
            $resolved = Resolve-Targets -RawTargets @("C:\test\folder") -SearchRoot "C:\"
            $resolved | Should Be @("C:\test\folder")
        }

        It "Should return an empty array for non-existent targets" {
            Mock Get-ChildItem { param($Path, $ErrorAction) return $null }
            $resolved = Resolve-Targets -RawTargets @("nonexistent.txt") -SearchRoot "C:\"
            $resolved | Should Be @()
        }

        It "Should handle multiple targets" {
            Mock Get-ChildItem {
                param($Path, $ErrorAction)
                if ($Path -like "*file1.txt") { return "C:\root\file1.txt" }
                if ($Path -like "*file2.txt") { return "C:\root\file2.txt" }
                return $null
            }
            $resolved = Resolve-Targets -RawTargets @("file1.txt", "file2.txt") -SearchRoot "C:\root"
            $resolved | Should Be @("C:\root\file1.txt", "C:\root\file2.txt")
        }
    }
}
