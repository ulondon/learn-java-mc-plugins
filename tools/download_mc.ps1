param(
    [string]$TargetPath = "$env:USERPROFILE\Downloads"
)

$apiBaseUrl = "https://api.papermc.io/v2/projects/paper"

if (-not (Test-Path $TargetPath)) {
    New-Item -ItemType Directory -Path $TargetPath -Force | Out-Null
    Write-Host "Created directory: $TargetPath" -ForegroundColor Yellow
}

try {
    $projectInfo = Invoke-RestMethod -Uri $apiBaseUrl
    $latestVersion = $projectInfo.versions[-1]
    Write-Host "Latest PaperMC version: $latestVersion" -ForegroundColor Green
}
catch {
    Write-Host "Error fetching latest version: $_" -ForegroundColor Red
    exit 1
}

try {
    $versionInfo = Invoke-RestMethod -Uri "$apiBaseUrl/versions/$latestVersion"
    $latestBuild = $versionInfo.builds[-1]
    Write-Host "Latest build: $latestBuild" -ForegroundColor Green
}
catch {
    Write-Host "Error fetching build info: $_" -ForegroundColor Red
    exit 1
}

# Download
$fileName = "paper-$latestVersion-$latestBuild.jar"
$downloadUrl = "$apiBaseUrl/versions/$latestVersion/builds/$latestBuild/downloads/$fileName"
$TargetPath = Join-Path $TargetPath $fileName

Write-Host "Downloading PaperMC $latestVersion build $latestBuild..." -ForegroundColor Yellow

try {
    Invoke-WebRequest -Uri $downloadUrl -OutFile $TargetPath
    Write-Host "Download complete!" -ForegroundColor Green
    Write-Host "File saved to: $outputPath" -ForegroundColor Cyan
    
    # Show file size
    $fileInfo = Get-Item $outputPath
    Write-Host "File size: $([math]::Round($fileInfo.Length / 1MB, 2)) MB" -ForegroundColor Cyan
}
catch {
    Write-Host "Error downloading file: $_" -ForegroundColor Red
    exit 1
}
