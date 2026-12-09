param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$File,

    [ValidateSet("pdflatex", "lualatex", "xelatex")]
    [string]$Engine = "pdflatex",

    [switch]$KeepAux
)

$resolved = Resolve-Path $File -ErrorAction SilentlyContinue
if (-not $resolved) {
    Write-Host "Error: File not found: $File" -ForegroundColor Red
    exit 1
}

$texPath = $resolved.Path
$workDir = Split-Path -Parent $texPath
$baseName = [System.IO.Path]::GetFileNameWithoutExtension($texPath)

Write-Host "--> [$Engine] Compiling $baseName.tex (Pass 1)..." -ForegroundColor Cyan
& $Engine -interaction=nonstopmode -output-directory="$workDir" "$texPath" | Out-Null

Write-Host "--> [$Engine] Resolving cross-references (Pass 2)..." -ForegroundColor Cyan
& $Engine -interaction=nonstopmode -output-directory="$workDir" "$texPath" | Out-Null

$pdfPath = Join-Path $workDir "$baseName.pdf"
if (Test-Path $pdfPath) {
    if (-not $KeepAux) {
        foreach ($ext in @("aux", "log", "out", "toc", "fls", "fdb_latexmk", "synctex.gz")) {
            $aux = Join-Path $workDir "$baseName.$ext"
            if (Test-Path $aux) { Remove-Item $aux -Force -ErrorAction SilentlyContinue }
        }
    }
    Write-Host "==> Build complete: $pdfPath" -ForegroundColor Green
} else {
    Write-Host "Error: PDF not generated. Check $baseName.log for details." -ForegroundColor Red
    exit 1
}
