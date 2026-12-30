$ErrorActionPreference = "Stop"

try {
    $inputJson = [Console]::In.ReadToEnd() | ConvertFrom-Json

    $filePath = $inputJson.tool_input.file_path

    if ([string]::IsNullOrWhiteSpace($filePath)) {
        exit 0
    }

    if ([System.IO.Path]::GetExtension($filePath) -ne ".cs") {
        exit 0
    }

    $root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)

    $solution = Get-ChildItem -Path $root -File |
        Where-Object { $_.Extension -in ".sln", ".slnx" } |
        Select-Object -First 1

    if (-not $solution) {
        Write-Error "Solution file not found."
        exit 1
    }

    $relativePath = [System.IO.Path]::GetRelativePath(
        $root,
        $filePath
    )

    dotnet format whitespace $solution.FullName `
        --include $relativePath `
        --no-restore `
        --verbosity quiet

    if ($LASTEXITCODE -ne 0) {
        Write-Error "C# formatting failed."
        exit 1
    }

    Write-Output "C# formatting completed."
}
catch {
    Write-Error $_
    exit 1
}
