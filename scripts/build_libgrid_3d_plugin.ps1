[CmdletBinding()]
param(
    [string]$CudaArch = "86",
    [string]$TensorRTRoot = "",
    [string]$BuildRoot = "",
    [switch]$Install,
    [switch]$SkipLoadCheck,
    [string]$VsDevCmdPath = ""
)
$ErrorActionPreference = "Stop"
$implementation = Join-Path $PSScriptRoot "build_grid_sample_plugin.ps1"
if (-not (Test-Path -LiteralPath $implementation -PathType Leaf)) {
    Write-Host "[grid-plugin] Build implementation missing: $implementation"
    exit 1
}
& $implementation @PSBoundParameters
if (-not $?) { exit 1 }
exit 0
