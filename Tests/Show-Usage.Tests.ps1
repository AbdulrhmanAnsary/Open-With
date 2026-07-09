Describe "Show-Usage" {
    BeforeAll {
        # Import the function to be tested
        . "$PSScriptRoot\..\OpenWithModules\Show-Usage.ps1"
    }

    It "Should call Get-Help with the provided ScriptPath and -Full parameter" {
        # Mock Get-Help to check if it's called correctly
        Mock Get-Help {
            param($Path, $Full)
            $script:GetHelpCalledWith = $Path
            $script:GetHelpFullParameter = $Full
        }

        $testScriptPath = "C:\TestScript.ps1"
        Show-Usage -ScriptPath $testScriptPath

        # Assert that Get-Help was called with the correct parameters
        $script:GetHelpCalledWith | Should Be $testScriptPath
        $script:GetHelpFullParameter | Should BeTrue
    }
}
