<CodeBlock language="powershell" editable>
    # .claude/hooks/protect-files.ps1

    $ErrorActionPreference = "Stop"

    $inputData = [Console]::In.ReadToEnd()

    if ([string]::IsNullOrWhiteSpace($inputData)) 
    {
        exit 0
    }

    try 
    {
        $hookData = $inputData | ConvertFrom-Json
    }
    catch 
    {
        Write-Error "Unable to parse hook input."
        exit 2
    }

    $toolName = $hookData.tool_name
    $toolInput = $hookData.tool_input
   
    # Extract target paths based on the tool

    $targetPaths = @()

    switch ($toolName) 
    {
        "Edit" { $targetPaths += $toolInput.file_path }
        "Write" { $targetPaths += $toolInput.file_path }
        "MultiEdit" { $targetPaths += $toolInput.file_path }
        default { exit 0 }
    }

    # Protected files and directories

    $protectedPatterns = @(
    '.env($|.)',
    '(^|[\/])secrets([\/]|$)',
    'appsettings.Production.json$',
    'credentials.json$',
    'service-account.*.json$',
    '(^|[\/]).git([\/]|$)',
    '(^|[\/])bin([\/]|$)',
    '(^|[\/])obj([\/]|$)'
    )

    foreach ($path in $targetPaths) 
    {
        if ([string]::IsNullOrWhiteSpace($path)) 
        {
            continue
        }

        $normalizedPath = $path.Replace('', '/')

        foreach ($pattern in $protectedPatterns) 
        {
            if ($normalizedPath -match $pattern) 
            {
                Write-Host "BLOCKED: Protected file modification."
                Write-Host "File: $normalizedPath"

                # Exit code 2 blocks the operation
                exit 2
            }
        }
    }

    exit 0

</CodeBlock>
