# install-karpathy.ps1
# Installs Andrej Karpathy's CLAUDE.md automatically
# Usage: .\install-karpathy.ps1 [-ProjectPath <path>] [-Force]

param(
    [string]$ProjectPath = (Get-Location).Path,
    [switch]$Force = $false
)

$claudeFile = Join-Path $ProjectPath "CLAUDE.md"
$repoUrl = "https://raw.githubusercontent.com/forrestchang/andrej-karpathy-skills/main/CLAUDE.md"

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Karpathy Principles Installation" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# Check if file already exists
if ((Test-Path $claudeFile) -and -not $Force) {
    Write-Host "[INFO] CLAUDE.md already exists at $claudeFile" -ForegroundColor Yellow
    $response = Read-Host "Replace? (y/n)"
    if ($response -ne "y" -and $response -ne "yes") {
        Write-Host "[CANCELLED] Keeping existing CLAUDE.md" -ForegroundColor Yellow
        exit 0
    }
}

# Download the file
Write-Host "[DOWNLOADING] Fetching from GitHub..." -ForegroundColor Cyan
try {
    Invoke-WebRequest -Uri $repoUrl -OutFile $claudeFile -ErrorAction Stop
    Write-Host "[OK] Downloaded successfully" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Download failed: $_" -ForegroundColor Red
    exit 1
}

# Verify the file was created and is not empty
if (-not (Test-Path $claudeFile)) {
    Write-Host "[ERROR] File was not created" -ForegroundColor Red
    exit 1
}

$fileItem = Get-Item $claudeFile
$size = $fileItem.Length

if ($size -eq 0) {
    Write-Host "[ERROR] Downloaded file is empty" -ForegroundColor Red
    Remove-Item $claudeFile
    exit 1
}

# Count lines and display info
$lines = @(Get-Content $claudeFile | Measure-Object -Line).Count

Write-Host ""
Write-Host "[OK] Installation successful!" -ForegroundColor Green
Write-Host "File: $claudeFile" -ForegroundColor Gray
Write-Host "Size: $size bytes" -ForegroundColor Gray
Write-Host "Lines: $lines" -ForegroundColor Gray
Write-Host ""
Write-Host "Next: Add this to your project's Claude Code config" -ForegroundColor Cyan
