Describe "Start-Launcher" {
    BeforeAll {
        . "$PSScriptRoot\..\OpenWithModules\Start-Launcher.ps1"
    }

    It "Should call Start-Process with correct FilePath and ArgumentList" {
        # Mock Start-Process to capture its parameters
        Mock Start-Process {
            param($FilePath, $ArgumentList)
            $script:StartProcessCalledWithFilePath = $FilePath
            $script:StartProcessCalledWithArgumentList = $ArgumentList
        }

        $launcherPath = "C:\Program Files\App\app.exe"
        $filePaths = @("C:\path with spaces\file1.txt", "C:\path\file2.pdf")

        Start-Launcher -LauncherPath $launcherPath -FilePaths $filePaths

        # Assert that Start-Process was called with the correct parameters
        $script:StartProcessCalledWithFilePath | Should Be $launcherPath
        $script:StartProcessCalledWithArgumentList | Should Be $filePaths
    }

    It "Should write an error if Start-Process fails" {
        # Mock Start-Process to throw an error
        Mock Start-Process { throw "Simulated launch error" }

        $launcherPath = "C:\Program Files\App\app.exe"
        $filePaths = @("C:\path\file.txt")

        # Capture error output
        $errorOutput = @{}
        Invoke-Command { Start-Launcher -LauncherPath $launcherPath -FilePaths $filePaths } -ErrorVariable errorOutput

        # Assert that an error was written
        $errorOutput.Count | Should BeGreaterThan 0
        $errorOutput[0].Exception.Message | Should Contain "Simulated launch error"
    }
}
