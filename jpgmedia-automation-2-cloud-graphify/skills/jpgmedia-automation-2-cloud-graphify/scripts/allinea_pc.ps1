# Allinea la repository locale al cloud (fetch + pull --ff-only) e, se richiesto,
# sposta i file di lavoro ignorati da git (video, audio, render) su D:.
# Non tocca mai la cronologia remota: niente push, niente reset, niente force.
#
# Uso:
#   powershell -ExecutionPolicy Bypass -File allinea_pc.ps1 -Repo "D:\...\repo"
#   powershell -ExecutionPolicy Bypass -File allinea_pc.ps1 -Repo "D:\...\repo" -SpostaSu "D:\LA MUCCA ROSSA\CANALI\SETARTE\_da_repo"
# Uscita: 0 = allineato, 2 = fermato per modifiche locali, 1 = errore.
param(
    [string]$Repo = (Get-Location).Path,
    [string]$Branch = 'main',
    [string]$SpostaSu = ''
)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
Set-Location -LiteralPath $Repo

git fetch origin $Branch
if ($LASTEXITCODE -ne 0) { Write-Host "ERRORE: git fetch fallito."; exit 1 }

# Le modifiche locali non salvate bloccano il pull (i file ignorati non contano).
$sporco = git status --porcelain
if ($sporco) {
    Write-Host "STOP: ci sono modifiche locali non salvate, pull NON eseguito:"
    $sporco | ForEach-Object { Write-Host "  $_" }
    exit 2
}

git pull --ff-only origin $Branch
if ($LASTEXITCODE -ne 0) { Write-Host "ERRORE: pull --ff-only fallito (storie divergenti). Nessun file cambiato."; exit 1 }
Write-Host "OK: repository allineata a origin/$Branch."

if ($SpostaSu) {
    $radice = (git rev-parse --show-toplevel).Trim() -replace '/', '\'
    $dest = [IO.Path]::GetFullPath($SpostaSu)
    if ($dest.TrimEnd('\').StartsWith($radice.TrimEnd('\'), [StringComparison]::OrdinalIgnoreCase)) {
        Write-Host "ERRORE: -SpostaSu deve stare fuori dalla repository."; exit 1
    }
    # Solo file ignorati da git (.gitignore: video, audio, output_video/, render_temp/).
    $lista = (git -c core.quotepath=off ls-files --others --ignored --exclude-standard -z) -split "`0" | Where-Object { $_ }
    $spostati = 0
    foreach ($rel in $lista) {
        $da = Join-Path $radice $rel
        $a = Join-Path $dest $rel
        if (Test-Path -LiteralPath $a) { Write-Host "SALTATO (esiste gia): $a"; continue }
        New-Item -ItemType Directory -Force -Path (Split-Path $a) | Out-Null
        Move-Item -LiteralPath $da -Destination $a
        $spostati++
    }
    Write-Host "OK: $spostati file di lavoro spostati in $dest."
}
exit 0
