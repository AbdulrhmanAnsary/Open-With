Describe "Prefer-Exe" {
    BeforeAll {
        . "$PSScriptRoot\..\OpenWithModules\Prefer-Exe.ps1"
    }

    It "Should return null if no paths are provided" {
        Prefer-Exe -Paths @() | Should BeNull
    }

    It "Should return the .exe path if available" {
        $paths = @("C:\Program Files\App\app.com", "C:\Program Files\App\app.exe", "C:\Program Files\App\app.dll")
        (Prefer-Exe -Paths $paths) | Should Be "C:\Program Files\App\app.exe"
    }

    It "Should return the first path if no .exe is available" {
        $paths = @("C:\Program Files\App\app.com", "C:\Program Files\App\app.dll")
        (Prefer-Exe -Paths $paths) | Should Be "C:\Program Files\App\app.com"
    }

    It "Should handle single path correctly" {
        $paths = @("C:\Program Files\App\app.exe")
        (Prefer-Exe -Paths $paths) | Should Be "C:\Program Files\App\app.exe"
    }

    It "Should handle single non-exe path correctly" {
        $paths = @("C:\Program Files\App\app.com")
        (Prefer-Exe -Paths $paths) | Should Be "C:\Program Files\App\app.com"
    }
}
