[CmdletBinding()]
param(
    [string]$PythonPath = $env:NETWORK_SECURITY_PYTHON
)

$ErrorActionPreference = "Stop"
$repositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

foreach ($command in @("typst", "typstyle")) {
    if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
        throw "$command was not found on PATH."
    }
}

if ([string]::IsNullOrWhiteSpace($PythonPath)) {
    $pythonCommand = Get-Command python -ErrorAction SilentlyContinue
    if (-not $pythonCommand) {
        throw "Python was not found. Pass -PythonPath with a Python executable."
    }
    $PythonPath = $pythonCommand.Source
}

& $PythonPath -c "import fitz"
if ($LASTEXITCODE -ne 0) {
    throw "PyMuPDF is required by scripts/verify_repository.py."
}

$typstFiles = Get-ChildItem -LiteralPath $repositoryRoot -Recurse -File -Filter "*.typ"
foreach ($typstFile in $typstFiles) {
    & typstyle --check $typstFile.FullName
    if ($LASTEXITCODE -ne 0) {
        throw "typstyle failed for $($typstFile.FullName)"
    }
}

$builds = @(
    @{
        Root = Join-Path $repositoryRoot "labs\01-secure-passwords-ssh"
        Input = "main.typ"
        Output = "report.pdf"
    },
    @{
        Root = Join-Path $repositoryRoot "final-review\primary"
        Input = "main.typ"
        Output = "Network-Security-Final-Review-Guide.pdf"
    },
    @{
        Root = Join-Path $repositoryRoot "final-review\supplemental"
        Input = "main.typ"
        Output = "Network-Security-Supplemental-Review-Guide.pdf"
    }
)

foreach ($build in $builds) {
    Push-Location $build.Root
    try {
        & typst compile --root $build.Root $build.Input $build.Output
        if ($LASTEXITCODE -ne 0) {
            throw "Typst compilation failed in $($build.Root)."
        }
    }
    finally {
        Pop-Location
    }
}

& $PythonPath (Join-Path $PSScriptRoot "verify_repository.py") $repositoryRoot
if ($LASTEXITCODE -ne 0) {
    throw "Repository verification failed."
}

Write-Host "Verification passed: $($typstFiles.Count) Typst files, $($builds.Count) PDF builds, four Packet Tracer activities, and two review datasets."
