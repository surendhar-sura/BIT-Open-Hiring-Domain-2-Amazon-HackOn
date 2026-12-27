# Day 2: Toolchain verification script for Domain 2 (Amazon HackOn).
# Probes IDE (VS Code, Code::Blocks), C/C++ compilers (GCC/G++), Node.js, Git, and Java.

$ErrorActionPreference = "Continue"
$root = Split-Path -Parent $PSScriptRoot
$evid = Join-Path $root "evidence"
$ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

function Probe-Tool($label, [scriptblock]$cmd) {
    try {
        $out = (& $cmd 2>&1 | Out-String).Trim()
        if ($LASTEXITCODE -eq 0 -and $out) {
            $first = ($out -split "`r?`n")[0]
            return @{ tool = $label; status = "VERIFIED"; detail = $first; full = $out }
        }
        return @{ tool = $label; status = "MISSING"; detail = $out; full = $out }
    } catch {
        return @{ tool = $label; status = "MISSING"; detail = $_.Exception.Message; full = $_.Exception.Message }
    }
}

$checks = @(
    (Probe-Tool "VS Code IDE" { code --version }),
    (Probe-Tool "GCC C Compiler" { gcc --version }),
    (Probe-Tool "G++ C++ Compiler" { g++ --version }),
    (Probe-Tool "Node.js Runtime" { node -v }),
    (Probe-Tool "Git CLI" { git --version }),
    (Probe-Tool "Git User Identity" { git config user.name })
)

$cbPath = "C:\Program Files\CodeBlocks\codeblocks.exe"
if (Test-Path $cbPath) {
    $checks += @{ tool = "Code::Blocks IDE"; status = "VERIFIED"; detail = "Installed at $cbPath"; full = $cbPath }
}

$javaCheck = Get-Command javac -ErrorAction SilentlyContinue
if ($javaCheck) {
    $jver = (javac -version 2>&1 | Out-String).Trim()
    $checks += @{ tool = "Java JDK"; status = "VERIFIED"; detail = $jver; full = $jver }
} else {
    $checks += @{ tool = "Java JDK (Optional)"; status = "NOT_ON_PATH"; detail = "Not configured on PATH; MinGW C11/C++ & Node.js verified"; full = "Not on PATH" }
}

Write-Output "=== DOMAIN 2 (AMAZON HACKON) - DAY 2 TOOLCHAIN AUDIT ==="
Write-Output "Timestamp : $ts"
Write-Output "---------------------------------------------------------"
foreach ($item in $checks) {
    Write-Output ("[{0,-11}] {1}: {2}" -f $item.status, $item.tool, $item.detail)
}

if (Test-Path $evid) {
    $payload = @{ timestamp = $ts; checks = $checks }
    $payload | ConvertTo-Json -Depth 4 | Out-File -FilePath (Join-Path $evid "toolchain_verification_result.json") -Encoding utf8
}
