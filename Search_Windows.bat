@echo off
setlocal
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
"Add-Type -AssemblyName Microsoft.VisualBasic; ^
Add-Type -AssemblyName System.Windows.Forms; ^
$ErrorActionPreference = 'SilentlyContinue'; ^
^
while ($true) { ^
    $target = [Microsoft.VisualBasic.Interaction]::InputBox('Folder to Search (e.g. Downloads, Desktop, or leave blank):', 'Step 1: Location', ''); ^
    if ($target -eq $null) { break }; ^
    $keyword = [Microsoft.VisualBasic.Interaction]::InputBox('Keyword to Find:', 'Step 2: Keyword', ''); ^
    if ([string]::IsNullOrWhiteSpace($keyword)) { break }; ^
    ^
    $searchPath = (Get-Location).Path; ^
    if (![string]::IsNullOrWhiteSpace($target)) { ^
        if (Test-Path $target) { $searchPath = (Get-Item $target).FullName } ^
        else { ^
            $stdPaths = @('Desktop','Downloads','Documents','Music','Pictures','Videos'); ^
            if ($stdPaths -contains $target) { $searchPath = [System.IO.Path]::Combine($HOME, $target) } ^
            else { ^
                Write-Host \"Resolving '$target'...\" -ForegroundColor Gray; ^
                $found = Get-ChildItem -Path $HOME -Directory -Filter $target -Recurse -Depth 1 | Select-Object -First 1; ^
                if ($found) { $searchPath = $found.FullName } ^
            } ^
        } ^
    }; ^
    ^
    Write-Host \"Searching for '$keyword' in $searchPath...\" -ForegroundColor Cyan; ^
    $sw = [System.Diagnostics.Stopwatch]::StartNew(); ^
    try { ^
        $files = [System.IO.Directory]::EnumerateFiles($searchPath, \"*$keyword*\", [System.IO.SearchOption]::AllDirectories); ^
        $c = 0; foreach ($f in $files) { Write-Host \" [FOUND] $f\" -ForegroundColor Green; $c++ }; ^
        $sw.Stop(); ^
        Write-Host \"`nFound $c matches in $($sw.Elapsed.TotalSeconds.ToString('F2'))s\" -ForegroundColor Gray; ^
    } catch { Write-Host 'Access Denied to some folders.' -ForegroundColor Red }; ^
    ^
    if ([System.Windows.Forms.MessageBox]::Show('Search Finished. Search again?', 'Continue?', 'YesNo') -eq 'No') { break }; ^
}"
