# Checa silenciosamente se há atualizações para a skill prof-heitor (Windows PowerShell).
# Cooldown padrão: 7 dias (604800s). Pode ser alterado via $env:PROF_HEITOR_UPDATE_INTERVAL.
# Saída:
#   - Vazia: atualizado, dentro do cooldown, ou offline/erro (falha silenciosa).
#   - UPDATE_AVAILABLE:<N>: há N commits novos disponíveis no remoto.

$ErrorActionPreference = "SilentlyContinue"

$SkillDir = Split-Path -Parent $PSScriptRoot
$StampFile = Join-Path $SkillDir ".last-update-check"
$Interval = 604800
if ($env:PROF_HEITOR_UPDATE_INTERVAL -match '^\d+$') {
    $Interval = [int64]$env:PROF_HEITOR_UPDATE_INTERVAL
}

$Now = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()

# 1. Cooldown: sai imediatamente sem usar rede se checou recentemente
if (Test-Path $StampFile) {
    $LastRaw = (Get-Content $StampFile -Raw).Trim()
    if ($LastRaw -match '^\d+$') {
        if (($Now - [int64]$LastRaw) -lt $Interval) {
            exit 0
        }
    }
}

# 2. Garante que é um repo git
$IsGit = & git -C $SkillDir rev-parse --is-inside-work-tree 2>$null
if ($LASTEXITCODE -ne 0 -or $IsGit -ne "true") {
    exit 0
}

# Atualiza timestamp antes do fetch para evitar tentativas repetidas offline
try {
    Set-Content -Path $StampFile -Value $Now -NoNewline
} catch { }

# 3. Fetch leve com timeout de 5 segundos e falha silenciosa
try {
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = "git"
    $psi.Arguments = "-C `"$SkillDir`" -c http.lowSpeedLimit=1 -c http.lowSpeedTime=4 fetch --quiet"
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true

    $proc = [System.Diagnostics.Process]::Start($psi)
    if (-not $proc.WaitForExit(5000)) {
        try { $proc.Kill() } catch { }
        exit 0
    }
    if ($proc.ExitCode -ne 0) {
        exit 0
    }
} catch {
    exit 0
}

# 4. Conta commits à frente no upstream
$Ahead = (& git -C $SkillDir rev-list --count "HEAD..@{u}" 2>$null)
if ($LASTEXITCODE -eq 0 -and $Ahead -match '^\d+$' -and [int]$Ahead -gt 0) {
    Write-Output "UPDATE_AVAILABLE:$Ahead"
}

exit 0
