[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"
$repositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$labRoot = Join-Path $repositoryRoot "labs\01-secure-passwords-ssh"

if (-not (Get-Command typst -ErrorAction SilentlyContinue)) {
    throw "Typst was not found on PATH."
}

if (-not (Get-Command typstyle -ErrorAction SilentlyContinue)) {
    throw "typstyle was not found on PATH."
}

$typstFiles = Get-ChildItem -LiteralPath $labRoot -Recurse -File -Filter "*.typ"
foreach ($typstFile in $typstFiles) {
    & typstyle --check $typstFile.FullName
    if ($LASTEXITCODE -ne 0) {
        throw "typstyle failed for $($typstFile.FullName)"
    }
}

Push-Location $labRoot
try {
    & typst compile --root $labRoot "main.typ" "report.pdf"
    if ($LASTEXITCODE -ne 0) {
        throw "Typst compilation failed."
    }
}
finally {
    Pop-Location
}

$requiredEvidence = @(
    "assets\topology-console.png",
    "assets\assessment-rta.png",
    "assets\assessment-sw1-security.png",
    "assets\completion.png",
    "report.pdf"
)

foreach ($relativePath in $requiredEvidence) {
    $targetPath = Join-Path $labRoot $relativePath
    if (-not (Test-Path -LiteralPath $targetPath -PathType Leaf)) {
        throw "Required evidence is missing: $relativePath"
    }
    if ((Get-Item -LiteralPath $targetPath).Length -eq 0) {
        throw "Required evidence is empty: $relativePath"
    }
}

Write-Host "Verification passed: $($typstFiles.Count) Typst files and $($requiredEvidence.Count) required artifacts."
