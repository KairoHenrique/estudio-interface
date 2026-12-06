$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$catalog = Get-Content (Join-Path $root "catalog.json") -Raw | ConvertFrom-Json

foreach ($source in $catalog.sources) {
    Write-Host "INSTALL $($source.source)"
    npx --yes skills add $source.source -g -a cursor -y --skill '*' --copy
    if ($LASTEXITCODE -ne 0) {
        throw "A instalacao falhou: $($source.source)"
    }
}

$cursorSkills = Join-Path $env:USERPROFILE ".cursor\skills"
$agentsSkills = Join-Path $env:USERPROFILE ".agents\skills"
New-Item -ItemType Directory -Path $cursorSkills -Force | Out-Null

if (Test-Path $agentsSkills) {
    Get-ChildItem $agentsSkills -Directory | ForEach-Object {
        $link = Join-Path $cursorSkills $_.Name
        if (-not (Test-Path $link)) {
            New-Item -ItemType Junction -Path $link -Target $_.FullName | Out-Null
            Write-Host "LINK $($_.Name)"
        }
    }
}

$studioSource = Join-Path $root "skills\ui-studio"
$studioDestination = Join-Path $cursorSkills "ui-studio"
$existing = Get-Item $studioDestination -Force -ErrorAction SilentlyContinue
if ($null -ne $existing) {
    if ($existing.Attributes -band [System.IO.FileAttributes]::ReparsePoint) {
        cmd /c rmdir "$studioDestination" | Out-Null
    } else {
        Remove-Item $studioDestination -Recurse -Force
    }
}
Copy-Item $studioSource $studioDestination -Recurse
Write-Host "COPIED ui-studio"
Write-Host "Pronto. Abra um chat novo no Cursor para a lista de skills aparecer."
