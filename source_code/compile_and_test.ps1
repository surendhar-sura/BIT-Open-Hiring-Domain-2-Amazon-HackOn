# Automated C11 Compilation & Test Harness for Domain 2 (Amazon HackOn).
# Compiles Day 3 + 5 C exercises with gcc -Wall -Wextra -std=c11 and executes 19 test cases.

$ErrorActionPreference = "Stop"
$srcDir = $PSScriptRoot
$binDir = Join-Path $srcDir "bin"
$evidDir = Join-Path (Split-Path -Parent $srcDir) "evidence"
New-Item -ItemType Directory -Force -Path $binDir | Out-Null

$sources = @(
    "day3_datatypes_io.c",
    "ex01_leap_year_validator.c",
    "ex02_grade_evaluator.c",
    "ex03_factorial_calculator.c",
    "ex04_fibonacci_series.c",
    "ex05_prime_and_digit_sum.c"
)

Write-Output "=== DOMAIN 2 (AMAZON HACKON) - C11 COMPILATION & TEST EXECUTION ==="
Write-Output ("Compiler: " + ((gcc --version | Select-Object -First 1).Trim()) + " | Timestamp: " + (Get-Date -Format "yyyy-MM-dd HH:mm:ss"))
Write-Output "------------------------------------------------------------------------"

foreach ($src in $sources) {
    $inFile = Join-Path $srcDir $src
    $exeName = [System.IO.Path]::GetFileNameWithoutExtension($src) + ".exe"
    $outFile = Join-Path $binDir $exeName
    & gcc -Wall -Wextra -std=c11 $inFile -o $outFile
    if ($LASTEXITCODE -ne 0) {
        throw "Compilation failed for $src"
    }
    Write-Output "[COMPILED] $src -> bin\$exeName (0 errors)"
}

$cases = @(
    @{ exe="day3_datatypes_io.exe"; args=@("--demo"); expect="Cast Float Pct      : 100.00%"; expectRc=0 },
    @{ exe="ex01_leap_year_validator.exe"; args=@("2024"); expect="2024 is Leap Year"; expectRc=0 },
    @{ exe="ex01_leap_year_validator.exe"; args=@("1900"); expect="1900 is Not a Leap Year"; expectRc=0 },
    @{ exe="ex01_leap_year_validator.exe"; args=@("2000"); expect="2000 is Leap Year"; expectRc=0 },
    @{ exe="ex01_leap_year_validator.exe"; args=@("-4"); expect="Validation Error:"; expectRc=1 },
    @{ exe="ex02_grade_evaluator.exe"; args=@("94"); expect="O (Outstanding) - PASS"; expectRc=0 },
    @{ exe="ex02_grade_evaluator.exe"; args=@("75"); expect="A (Very Good) - PASS"; expectRc=0 },
    @{ exe="ex02_grade_evaluator.exe"; args=@("42"); expect="U (Needs Improvement) - FAIL"; expectRc=0 },
    @{ exe="ex02_grade_evaluator.exe"; args=@("105"); expect="Validation Error:"; expectRc=1 },
    @{ exe="ex03_factorial_calculator.exe"; args=@("0"); expect="0! = 1"; expectRc=0 },
    @{ exe="ex03_factorial_calculator.exe"; args=@("5"); expect="5! = 120"; expectRc=0 },
    @{ exe="ex03_factorial_calculator.exe"; args=@("12"); expect="12! = 479001600"; expectRc=0 },
    @{ exe="ex03_factorial_calculator.exe"; args=@("25"); expect="Validation Error:"; expectRc=1 },
    @{ exe="ex04_fibonacci_series.exe"; args=@("1"); expect="Fibonacci(1): 0"; expectRc=0 },
    @{ exe="ex04_fibonacci_series.exe"; args=@("8"); expect="Fibonacci(8): 0 1 1 2 3 5 8 13"; expectRc=0 },
    @{ exe="ex04_fibonacci_series.exe"; args=@("0"); expect="Validation Error:"; expectRc=1 },
    @{ exe="ex05_prime_and_digit_sum.exe"; args=@("29"); expect="N=29 | Prime=YES | DigitSum=11"; expectRc=0 },
    @{ exe="ex05_prime_and_digit_sum.exe"; args=@("1"); expect="N=1 | Prime=NO | DigitSum=1"; expectRc=0 },
    @{ exe="ex05_prime_and_digit_sum.exe"; args=@("997"); expect="N=997 | Prime=YES | DigitSum=25"; expectRc=0 }
)

Write-Output "------------------------------------------------------------------------"
$passed = 0
$results = @()
foreach ($c in $cases) {
    $exePath = Join-Path $binDir $c.exe
    $ErrorActionPreference = "Continue"
    $stdout = (& $exePath @($c.args) 2>&1 | Out-String).Trim()
    $rc = $LASTEXITCODE
    $ErrorActionPreference = "Stop"
    $ok = ($rc -eq $c.expectRc) -and ($stdout.Contains($c.expect))
    if ($ok) { $passed++ }
    $tag = if ($ok) { "PASS" } else { "FAIL" }
    $firstLine = ($stdout -split "`r?`n")[0]
    Write-Output "[$tag] $($c.exe) $($c.args -join ' ') -> $firstLine"
    $results += @{
        exe = $c.exe
        args = ($c.args -join " ")
        exit_code = $rc
        stdout = $stdout
        passed = $ok
    }
}

Write-Output "------------------------------------------------------------------------"
Write-Output "SUMMARY: $passed/$($cases.Count) compiled C11 test cases PASSED"

$jsonOut = @{
    timestamp = (Get-Date -Format "yyyy-MM-dd HH:mm:ss")
    compiler = ((gcc --version | Select-Object -First 1).Trim())
    total_cases = $cases.Count
    passed_cases = $passed
    cases = $results
}
if (Test-Path $evidDir) {
    $jsonOut | ConvertTo-Json -Depth 4 | Out-File -FilePath (Join-Path $evidDir "c_test_results.json") -Encoding utf8
}
if ($passed -ne $cases.Count) { exit 1 }
