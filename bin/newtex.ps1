param(
    [Parameter(Position=0)]
    [string]$Template,

    [Parameter(Position=1)]
    [string]$Name
)

$repoRoot = Split-Path -Parent $PSScriptRoot
$startersDir = Join-Path $repoRoot "starters"

if (-not $Template -or -not $Name) {
    Write-Host "Usage: newtex <template> <output-name>" -ForegroundColor Cyan
    Write-Host "Available starters:" -ForegroundColor Yellow
    Get-ChildItem $startersDir -Filter "*.tex" | ForEach-Object {
        Write-Host "  - $($_.BaseName)"
    }
    exit 0
}

$srcFile = Join-Path $startersDir "$Template.tex"
if (-not (Test-Path $srcFile)) {
    Write-Host "Error: Starter '$Template' not found in $startersDir" -ForegroundColor Red
    Write-Host "Available starters:" -ForegroundColor Yellow
    Get-ChildItem $startersDir -Filter "*.tex" | ForEach-Object { Write-Host "  - $($_.BaseName)" }
    exit 1
}

$outFile = if ($Name.EndsWith(".tex")) { $Name } else { "$Name.tex" }
$dstPath = Join-Path (Get-Location).Path $outFile

if (Test-Path $dstPath) {
    Write-Host "Error: '$outFile' already exists in current directory." -ForegroundColor Red
    exit 1
}

Copy-Item -Path $srcFile -Destination $dstPath -Force
Write-Host "Created $outFile from '$Template' starter." -ForegroundColor Green
