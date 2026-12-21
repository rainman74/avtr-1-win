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

function Write-Step([string]$Message) {
    Write-Host "[grid-plugin] $Message"
}

function Invoke-Checked {
    param(
        [Parameter(Mandatory = $true)][string]$FilePath,
        [string[]]$ArgumentList = @()
    )
    & $FilePath @ArgumentList
    if ($LASTEXITCODE -ne 0) {
        throw "$([IO.Path]::GetFileName($FilePath)) failed with exit code $LASTEXITCODE"
    }
}

function Initialize-VisualStudioEnvironment([string]$ExplicitVsDevCmdPath) {
    $devCmd = $ExplicitVsDevCmdPath
    if (-not $devCmd -and $env:VSINSTALLDIR) {
        $candidate = Join-Path $env:VSINSTALLDIR "Common7\Tools\VsDevCmd.bat"
        if (Test-Path -LiteralPath $candidate) { $devCmd = $candidate }
    }
    if (-not $devCmd) {
        $vswhere = Join-Path ${env:ProgramFiles(x86)} "Microsoft Visual Studio\Installer\vswhere.exe"
        if (Test-Path -LiteralPath $vswhere) {
            $installation = & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
            if ($LASTEXITCODE -eq 0 -and $installation) {
                $candidate = Join-Path ([string]$installation).Trim() "Common7\Tools\VsDevCmd.bat"
                if (Test-Path -LiteralPath $candidate) { $devCmd = $candidate }
            }
        }
    }
    if (-not $devCmd -or -not (Test-Path -LiteralPath $devCmd)) {
        throw "Visual Studio x64 Build Tools not found. Install the MSVC C++ toolchain or pass -VsDevCmdPath."
    }
    Write-Step "Initializing x64 MSVC environment"
    $command = 'call "' + $devCmd + '" -arch=x64 -host_arch=x64 -no_logo >nul && set'
    $environment = & $env:ComSpec /d /s /c $command
    if ($LASTEXITCODE -ne 0) { throw "VsDevCmd initialization failed with exit code $LASTEXITCODE" }
    foreach ($line in $environment) {
        $separator = $line.IndexOf("=")
        if ($separator -le 0) { continue }
        $name = $line.Substring(0, $separator)
        if ($name -notmatch '^[A-Za-z_][A-Za-z0-9_()]*$') { continue }
        [Environment]::SetEnvironmentVariable($name, $line.Substring($separator + 1), "Process")
    }
}

function Get-PythonCandidates {
    $result = New-Object System.Collections.Generic.List[string]
    $roots = @()
    if ($env:VIRTUAL_ENV) { $roots += $env:VIRTUAL_ENV }
    $roots += (Join-Path $script:AvtrRoot ".venv")
    $roots += (Join-Path $script:AvtrRoot "venv")
    foreach ($root in $roots) {
        $candidate = Join-Path $root "Scripts\python.exe"
        if ((Test-Path -LiteralPath $candidate) -and -not $result.Contains($candidate)) {
            [void]$result.Add($candidate)
        }
    }
    return @($result)
}

function Find-TensorRtLibrary([string]$Root) {
    $candidates = @(
        (Join-Path $Root "lib\nvinfer_10.dll"),
        (Join-Path $Root "bin\nvinfer_10.dll"),
        (Join-Path $Root "nvinfer_10.dll")
    )
    foreach ($python in $script:PythonCandidates) {
        $environmentRoot = Split-Path -Parent (Split-Path -Parent $python)
        $libraryDirectory = Join-Path $environmentRoot "Lib\site-packages\tensorrt_libs"
        if (Test-Path -LiteralPath $libraryDirectory -PathType Container) {
            $candidates += (Join-Path $libraryDirectory "nvinfer_10.dll")
        }
    }
    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            return [IO.Path]::GetFullPath($candidate)
        }
    }
    throw "nvinfer_10.dll not found under TensorRTRoot or the local Python tensorrt_libs package."
}

function Ensure-ImportLibrary([string]$Root, [string]$DllPath) {
    $existing = @(
        (Join-Path $Root "lib\nvinfer_10.lib"),
        (Join-Path $Root "lib\nvinfer.lib"),
        (Join-Path $Root "nvinfer_10.lib")
    )
    foreach ($candidate in $existing) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            return @{ Directory = (Split-Path $candidate -Parent); Path = $candidate; Generated = $false }
        }
    }
    $generated = Join-Path $script:AbsoluteBuildRoot "import-lib\nvinfer_10.lib"
    if (Test-Path -LiteralPath $generated -PathType Leaf) {
        return @{ Directory = (Split-Path $generated -Parent); Path = $generated; Generated = $false }
    }

    $dumpbin = Get-Command dumpbin.exe -ErrorAction SilentlyContinue
    $libTool = Get-Command lib.exe -ErrorAction SilentlyContinue
    if (-not $dumpbin -or -not $libTool) {
        throw "nvinfer_10.lib is missing and dumpbin.exe/lib.exe are not available in the MSVC environment."
    }
    $directory = Join-Path $script:AbsoluteBuildRoot "import-lib"
    New-Item -ItemType Directory -Path $directory -Force | Out-Null
    $defPath = Join-Path $directory "nvinfer_10.def"
    $libPath = Join-Path $directory "nvinfer_10.lib"
    Write-Step "Generating nvinfer_10.lib from nvinfer_10.dll exports"
    $exports = & $dumpbin.Source /nologo /exports $DllPath
    if ($LASTEXITCODE -ne 0) { throw "dumpbin failed with exit code $LASTEXITCODE" }
    $names = New-Object System.Collections.Generic.List[string]
    foreach ($line in $exports) {
        if ($line -match '^\s+\d+\s+[0-9A-Fa-f]+\s+[0-9A-Fa-f]+\s+(\S+)\s*$') {
            [void]$names.Add($Matches[1])
        }
    }
    if ($names.Count -eq 0) { throw "No exports found in $DllPath" }
    $def = New-Object System.Collections.Generic.List[string]
    [void]$def.Add("LIBRARY nvinfer_10.dll")
    [void]$def.Add("EXPORTS")
    foreach ($name in $names) { [void]$def.Add("    $name") }
    [IO.File]::WriteAllLines($defPath, $def, (New-Object System.Text.ASCIIEncoding))
    & $libTool.Source /nologo /machine:x64 "/def:$defPath" "/out:$libPath" | Out-Null
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $libPath)) {
        throw "lib.exe could not create nvinfer_10.lib from the DLL exports"
    }
    return @{ Directory = $directory; Path = $libPath; Generated = $true }
}

function Test-PluginLoad([string]$PluginPath, [string]$SearchDirectory) {
    if ($SkipLoadCheck) {
        Write-Step "Skipping DLL load check (-SkipLoadCheck)"
        return
    }
    if (-not $script:LoadPython) { throw "A Python interpreter is required for the DLL load check; pass -SkipLoadCheck to omit it." }
    Write-Step "Checking DLL load: $PluginPath"
    $previousPath = $env:PATH
    try {
        $env:PATH = "$SearchDirectory;$previousPath"
        $code = "import ctypes,os,sys; getattr(os,'add_dll_directory',lambda p:None)(sys.argv[1]); ctypes.CDLL(sys.argv[2]); print('plugin load ok')"
        # -S skips local sitecustomize imports; ctypes and os are built in.
        & $script:LoadPython -S -B -c $code $SearchDirectory $PluginPath
        if ($LASTEXITCODE -ne 0) { throw "DLL load check failed: $PluginPath" }
    } finally {
        $env:PATH = $previousPath
    }
}

try {
    if ($env:OS -ne "Windows_NT") { throw "This optional build script is for Windows x64 only." }
    if ($CudaArch -notmatch '^[0-9]{2,3}(a|-real)?$') { throw "-CudaArch must be a CUDA architecture such as 86, 89 or 120." }
    $script:AvtrRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")).Path
    $pluginSource = Join-Path $script:AvtrRoot "third_party\grid-sample3d-trt-plugin"
    $runtimeDll = Join-Path $script:AvtrRoot "artifacts\main\renderer_runtime_artifacts\libgrid_sample_3d_plugin.dll"
    if (-not (Test-Path -LiteralPath (Join-Path $pluginSource "CMakeLists.txt") -PathType Leaf)) {
        throw "Bundled plugin source not found: $pluginSource"
    }
    $script:PythonCandidates = Get-PythonCandidates
    $script:LoadPython = $script:PythonCandidates | Select-Object -First 1
    if (-not $BuildRoot) { $BuildRoot = Join-Path $script:AvtrRoot ".windows-build\grid-plugin" }
    $script:AbsoluteBuildRoot = [IO.Path]::GetFullPath($BuildRoot)
    $configureDir = Join-Path $script:AbsoluteBuildRoot "build"
    $stageDir = Join-Path $script:AbsoluteBuildRoot "stage"
    New-Item -ItemType Directory -Path $configureDir -Force | Out-Null
    New-Item -ItemType Directory -Path $stageDir -Force | Out-Null

    if (-not $TensorRTRoot) { $TensorRTRoot = [string]$env:TENSORRT_ROOT }
    if (-not $TensorRTRoot) {
        $bundledTensorRt = Join-Path $script:AvtrRoot "third_party\tensorrt"
        $bundledInclude = Join-Path $bundledTensorRt "include"
        if ((Test-Path -LiteralPath (Join-Path $bundledInclude "NvInfer.h") -PathType Leaf) -and
            (Test-Path -LiteralPath (Join-Path $bundledInclude "NvInferRuntime.h") -PathType Leaf)) {
            $TensorRTRoot = $bundledTensorRt
            Write-Step "Using bundled official TensorRT 10.16.1.11 headers"
        }
    }
    if (-not $TensorRTRoot) {
        $cacheRoot = Join-Path $script:AvtrRoot ".windows-build\tensorrt-10.16.1.11"
        $fetcher = Join-Path $PSScriptRoot "fetch_tensorrt_headers.py"
        if (-not $script:LoadPython) {
            throw "A local Python interpreter is required to fetch the official TensorRT headers; pass -TensorRTRoot to use an existing distribution."
        }
        Write-Step "TensorRT headers not configured; using official 10.16.1.11 cache $cacheRoot"
        & $script:LoadPython -S -B $fetcher --target $cacheRoot
        if ($LASTEXITCODE -ne 0) {
            throw "Official TensorRT 10.16.1.11 headers could not be fetched. Provide -TensorRTRoot or set TENSORRT_ROOT for an offline build."
        }
        $TensorRTRoot = $cacheRoot
    }
    if (-not (Test-Path -LiteralPath $TensorRTRoot -PathType Container)) { throw "TensorRT root not found: $TensorRTRoot" }
    $resolvedTensorRt = (Resolve-Path -LiteralPath $TensorRTRoot).Path
    $includeDir = Join-Path $resolvedTensorRt "include"
    foreach ($header in @("NvInfer.h", "NvInferRuntime.h")) {
        if (-not (Test-Path -LiteralPath (Join-Path $includeDir $header) -PathType Leaf)) {
            throw "TensorRT 10 C++ headers not found at $includeDir (missing $header)."
        }
    }
    $dllPath = Find-TensorRtLibrary $resolvedTensorRt
    $dllDirectory = Split-Path -Parent $dllPath
    Write-Step "TensorRT DLL: $dllPath"

    Initialize-VisualStudioEnvironment $VsDevCmdPath
    $cmake = Get-Command cmake.exe -ErrorAction SilentlyContinue
    $ninja = Get-Command ninja.exe -ErrorAction SilentlyContinue
    $nvcc = Get-Command nvcc.exe -ErrorAction SilentlyContinue
    if (-not $cmake -or -not $ninja -or -not $nvcc) {
        throw "cmake.exe, ninja.exe and nvcc.exe must be available after Visual Studio initialization."
    }

    $importLibrary = Ensure-ImportLibrary $resolvedTensorRt $dllPath
    if ($importLibrary.Generated) { Write-Step "Generated import library: $($importLibrary.Path)" }

    Write-Step "Configuring bundled plugin source for CUDA architecture $CudaArch"
    $configureArguments = @(
        "-S", $pluginSource, "-B", $configureDir, "-G", "Ninja",
        "-DCMAKE_BUILD_TYPE=Release",
        "-DCMAKE_CUDA_ARCHITECTURES=$CudaArch",
        "-DCMAKE_CUDA_COMPILER=$($nvcc.Source)",
        "-DGRID_SAMPLE_3D_BUILD_TESTS=OFF",
        "-DTensorRT_ROOT=$resolvedTensorRt",
        "-DTensorRT_INCLUDE_DIR=$includeDir",
        "-DTensorRT_LIB_DIR=$($importLibrary.Directory)"
    )
    Invoke-Checked -FilePath $cmake.Source -ArgumentList $configureArguments
    Write-Step "Building Release plugin"
    Invoke-Checked -FilePath $cmake.Source -ArgumentList @("--build", $configureDir, "--target", "grid_sample_3d_plugin", "--parallel")

    $built = Get-ChildItem -LiteralPath $configureDir -Recurse -File -Filter "grid_sample_3d_plugin.dll" |
        Sort-Object LastWriteTimeUtc -Descending | Select-Object -First 1
    if (-not $built) { throw "Build completed without producing grid_sample_3d_plugin.dll" }
    $stagedDll = Join-Path $stageDir "libgrid_sample_3d_plugin.dll"
    Copy-Item -LiteralPath $built.FullName -Destination $stagedDll -Force
    if ((Get-Item -LiteralPath $stagedDll).Length -le 0) { throw "Built DLL is empty: $stagedDll" }
    Test-PluginLoad $stagedDll $dllDirectory

    $hadRuntimeDll = Test-Path -LiteralPath $runtimeDll -PathType Leaf
    $runtimeHashBefore = if ($hadRuntimeDll) { (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash } else { $null }
    if (-not $Install) {
        if ($hadRuntimeDll) {
            $runtimeHashAfter = (Get-FileHash -LiteralPath $runtimeDll -Algorithm SHA256).Hash
            if ($runtimeHashAfter -ne $runtimeHashBefore) { throw "Runtime DLL changed during a build without -Install" }
        }
        Write-Step "Staged DLL: $stagedDll"
        if ($hadRuntimeDll) {
            Write-Step "Bundled runtime DLL was not modified. Pass -Install to replace it."
        } else {
            Write-Step "Bundled runtime DLL is absent; it was not created without -Install."
        }
        return
    }

    $backupDir = Join-Path $script:AbsoluteBuildRoot "backups"
    New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
    $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $backupDll = Join-Path $backupDir "libgrid_sample_3d_plugin.$stamp.bak.dll"
    if ($hadRuntimeDll) {
        try {
            $stream = [IO.File]::Open($runtimeDll, [IO.FileMode]::Open, [IO.FileAccess]::ReadWrite, [IO.FileShare]::None)
            $stream.Close()
        } catch {
            throw "Runtime DLL is in use or not writable. Stop processes using it before -Install. $($_.Exception.Message)"
        }
        Copy-Item -LiteralPath $runtimeDll -Destination $backupDll -Force
    } else {
        Write-Step "Bundled runtime DLL is absent; installing without a previous-file backup"
    }
    $temporaryDll = "$runtimeDll.new-$PID"
    try {
        Copy-Item -LiteralPath $stagedDll -Destination $temporaryDll -Force
        [IO.File]::Copy($temporaryDll, $runtimeDll, $true)
        Remove-Item -LiteralPath $temporaryDll -Force
        Test-PluginLoad $runtimeDll $dllDirectory
    } catch {
        $installError = $_.Exception.Message
        if (Test-Path -LiteralPath $temporaryDll) { Remove-Item -LiteralPath $temporaryDll -Force -ErrorAction SilentlyContinue }
        try {
            if ($hadRuntimeDll) {
                Copy-Item -LiteralPath $backupDll -Destination $runtimeDll -Force
                Write-Step "Install validation failed; restored backup from $backupDll"
            } else {
                if (Test-Path -LiteralPath $runtimeDll) { Remove-Item -LiteralPath $runtimeDll -Force }
                Write-Step "Install validation failed; removed the newly created DLL"
            }
        } catch {
            Write-Warning "Automatic restore failed. Restore manually from $backupDll ($($_.Exception.Message))"
        }
        throw "Plugin install failed and was rolled back: $installError"
    }
    Write-Step "Installed DLL: $runtimeDll"
    if ($hadRuntimeDll) { Write-Step "Backup DLL: $backupDll" }
} catch {
    Write-Host "[grid-plugin] ERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
