<CodeBlock language="powershell" editable>
    $ErrorActionPreference = "Stop"

    try {
        $inputJson = [Console]::In.ReadToEnd() | ConvertFrom-Json

        $command = $inputJson.tool_input.command

        if ([string]::IsNullOrWhiteSpace($command)) {
            exit 0
        }

        $dangerousPatterns = @(
            '(?i)\bDROP\s+(DATABASE|TABLE|SCHEMA)\b',
            '(?i)\bTRUNCATE\s+TABLE\b',
            '(?i)\bdotnet\s+ef\s+database\s+drop\b',
            '(?i)\bRemove-Item\b.-Recurse.-Force'
        )

        foreach ($pattern in $dangerousPatterns) {
            if ($command -match $pattern) {
                Write-Output "Blocked: Potentially destructive command detected."
                Write-Output "Review the operation and obtain explicit approval."
                exit 2
            }
        }

        exit 0
    }
    catch {
        Write-Error $_
        exit 1
    }
</CodeBlock>