<CodeBlock language="powershell" editable>
    # .claude/hooks/validate-build.ps1

    $ErrorActionPreference = "Continue"

    Write-Host "========================================"
    Write-Host " EmployeeManagement Build Validation"
    Write-Host "========================================"

    Locate solution

    $solution = Get-ChildItem -Path "." -Filter "*.sln" -File | Select-Object -First 1

    if (-not $solution) 
    {
        $solution = Get-ChildItem -Path "." -Filter "*.slnx" -File | Select-Object -First 1
    }

    if (-not $solution) 
    {
        Write-Host "No solution file found. Skipping validation."
        exit 0
    }

    Write-Host "Building solution: $($solution.Name)"

    dotnet build $solution.FullName --no-restore --verbosity minimal

    $buildExitCode = $LASTEXITCODE

    if ($buildExitCode -ne 0) 
    {
        Write-Host "BUILD VALIDATION FAILED."
        Write-Host "Review compilation errors before completing the task."

        exit 2
    }

    Write-Host "BUILD VALIDATION PASSED."
    exit 0

</CodeBlock>
