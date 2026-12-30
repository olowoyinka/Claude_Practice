# .claude/hooks/format-csharp.ps1

$ErrorActionPreference = "Stop"

# Read Claude Code hook input
$inputData = [Console]::In.ReadToEnd()

if ([string]::IsNullOrWhiteSpace($inputData)) {
    exit 0
}

try {
    $hookData = $inputData | ConvertFrom-Json
}
catch {
    Write-Error "Invalid hook input."
    exit 2
}

$filePath = $hookData.tool_input.file_path

if ([string]::IsNullOrWhiteSpace($filePath)) {
    exit 0
}

# Only format C# files
if ([System.IO.Path]::GetExtension($filePath) -ne ".cs") {
    exit 0
}

if (-not (Test-Path -LiteralPath $filePath)) {
    exit 0
}

Write-Host "Formatting C# file: $filePath"

try {
    dotnet format whitespace `
        --include $filePath `
        --no-restore `
        --verbosity quiet

    if ($LASTEXITCODE -ne 0) {
        Write-Error "C# formatting failed."
        exit 2
    }

    Write-Host "C# formatting completed successfully."
}
catch {
    Write-Error "Formatting error: $($_.Exception.Message)"
    exit 2
}
