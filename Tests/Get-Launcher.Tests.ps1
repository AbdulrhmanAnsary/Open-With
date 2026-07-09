Describe "Get-Launcher" {
    BeforeAll {
        . "$PSScriptRoot\..\OpenWithModules\Get-Launcher.ps1"
        . "$PSScriptRoot\..\OpenWithModules\Prefer-Exe.ps1"
    }

    It "Should return the full path of an existing .exe launcher" {
        Mock Get-Command {
            param($Name, $All, $ErrorAction)
            if ($Name -eq "notepad") {
                return @(
                    [PSCustomObject]@{ Path = "C:\Windows\System32\notepad.exe"; Source = "notepad.exe" },
                    [PSCustomObject]@{ Path = "C:\Windows\System32\notepad.com"; Source = "notepad.com" }
                )
            }
            throw "Command not found"
        }
        Mock Prefer-Exe {
            param($Paths)
            return $Paths | Where-Object { $_ -like "*.exe" } | Select-Object -First 1
        }

        $launcherPath = Get-Launcher -LauncherName "notepad"
        $launcherPath | Should Be "C:\Windows\System32\notepad.exe"
    }

    It "Should return the full path of an existing .com launcher if no .exe is found" {
        Mock Get-Command {
            param($Name, $All, $ErrorAction)
            if ($Name -eq "cmd") {
                return @(
                    [PSCustomObject]@{ Path = "C:\Windows\System32\cmd.com"; Source = "cmd.com" }
                )
            }
            throw "Command not found"
        }
        Mock Prefer-Exe {
            param($Paths)
            return $Paths | Where-Object { $_ -like "*.com" } | Select-Object -First 1
        }

        $launcherPath = Get-Launcher -LauncherName "cmd"
        $launcherPath | Should Be "C:\Windows\System32\cmd.com"
    }

    It "Should throw an error if the launcher is not found" {
        Mock Get-Command { throw "Command not found" }
        { Get-Launcher -LauncherName "nonexistentapp" } | Should Throw "Launcher application 'nonexistentapp' not found."
    }

    It "Should throw an error if Prefer-Exe returns null" {
        Mock Get-Command {
            param($Name, $All, $ErrorAction)
            return @(
                [PSCustomObject]@{ Path = "C:\Program Files\App\app.dll"; Source = "app.dll" }
            )
        }
        Mock Prefer-Exe { return $null }

        { Get-Launcher -LauncherName "app" } | Should Throw "No suitable launcher found for 'app'."
    }
}
