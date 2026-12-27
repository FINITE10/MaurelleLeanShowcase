param([string]$LeanExe = "lean")
$ErrorActionPreference = "Stop"
$allowed = @("propext", "Classical.choice", "Quot.sound")
foreach ($f in (Get-ChildItem "$PSScriptRoot\theories\*.lean" | Sort-Object Name)) {
    $code = [System.IO.File]::ReadAllText($f.FullName)
    $ns = if ($code -match '(?m)^\s*namespace\s+(\w+)') { $Matches[1] + "." } else { "" }
    $probe = @($code) + ([regex]::Matches($code, '(?m)^\s*(?:theorem|lemma)\s+(\w+)') | ForEach-Object { "#print axioms $ns$($_.Groups[1].Value)" })
    $tmp = Join-Path $env:TEMP ("v_" + $f.Name)
    [System.IO.File]::WriteAllText($tmp, ($probe -join "`n") + "`n", [System.Text.UTF8Encoding]::new($false))
    $out = & $LeanExe $tmp 2>&1; $rc = $LASTEXITCODE
    Remove-Item $tmp -Force -ErrorAction SilentlyContinue
    if ($rc -ne 0) { throw "Kernel failed on $($f.Name)" }
    foreach ($l in $out) { if ($l -match 'depends on axioms:\s*\[([^\]]+)\]') { foreach ($a in ($Matches[1].Split(',') | ForEach-Object { $_.Trim() })) { if ($a -and $allowed -notcontains $a) { throw "Bad axiom $a in $($f.Name)" } } } }
    Write-Host "[VERIFIED] $($f.Name) (0 sorryAx)" -ForegroundColor Green
}
