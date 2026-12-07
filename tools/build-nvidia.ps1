# Build the NVIDIA GPU + 3.70 GHz CPU-optimized `larp.exe` binary.
# Uses `[profile.nvidia]` (fat LTO, single codegen unit) and AVX2/FMA/BMI2
# codegen for 3.70 GHz+ x86-64 CPUs.
param(
    [switch]$NativeCpu
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
Push-Location $RepoRoot
try {
    $env:RUSTFLAGS = if ($NativeCpu) {
        "-C target-cpu=native"
    } else {
        "-C target-feature=+avx2,+fma,+bmi1,+bmi2,+lzcnt,+popcnt"
    }
    cargo build --profile nvidia -p larp
    Write-Host "Built target\nvidia\larp.exe"
} finally {
    Remove-Item Env:RUSTFLAGS -ErrorAction SilentlyContinue
    Pop-Location
}
