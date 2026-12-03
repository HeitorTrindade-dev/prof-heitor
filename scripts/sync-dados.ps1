# Sincronização dinâmica dos dados do estudante com o repositório privado no GitHub (Windows PowerShell).
# Uso (rodar a partir da raiz do workspace de estudos):
#   powershell -ExecutionPolicy Bypass -File .agents/skills/prof-heitor/scripts/sync-dados.ps1 -PullOnly
#   powershell -ExecutionPolicy Bypass -File .agents/skills/prof-heitor/scripts/sync-dados.ps1 -Message "feat(calculo-2): nota P1 registrada"

param(
    [switch]$PullOnly,
    [string]$Message = "chore: atualiza acompanhamento academico"
)

$ErrorActionPreference = "SilentlyContinue"

function Invoke-GitTimeout {
    param([string]$ArgsString, [int]$TimeoutMs = 8000)
    try {
        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = "git"
        $psi.Arguments = $ArgsString
        $psi.UseShellExecute = $false
        $psi.RedirectStandardOutput = $true
        $psi.RedirectStandardError = $true
        $psi.CreateNoWindow = $true

        $proc = [System.Diagnostics.Process]::Start($psi)
        if (-not $proc.WaitForExit($TimeoutMs)) {
            try { $proc.Kill() } catch { }
            return -1
        }
        return $proc.ExitCode
    } catch {
        return -1
    }
}

# 1. Confirma repo Git
$Top = (& git rev-parse --show-toplevel 2>$null)
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($Top)) {
    Write-Output "NO_REPO"
    exit 0
}

# 2. Confirma remoto origin
& git remote get-url origin 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Output "NO_REMOTE"
    exit 0
}

# 3. Trava de segurança: skill ignorada
$SkillPath = Join-Path $Top ".agents/skills/prof-heitor"
if (Test-Path $SkillPath) {
    & git check-ignore -q ".agents/skills/prof-heitor" 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Output "SKILL_NOT_IGNORED"
        exit 0
    }
}

$Branch = (& git symbolic-ref --short HEAD 2>$null)
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($Branch)) {
    $Branch = "main"
}

$RebaseMerge = Join-Path $Top ".git/rebase-merge"
$RebaseApply = Join-Path $Top ".git/rebase-apply"

# Modo -PullOnly: início da sessão
if ($PullOnly) {
    $code = Invoke-GitTimeout "-c http.lowSpeedLimit=1 -c http.lowSpeedTime=5 pull --rebase --autostash --quiet origin $Branch"
    if ($code -eq 0) {
        Write-Output "PULLED"
    } elseif ((Test-Path $RebaseMerge) -or (Test-Path $RebaseApply)) {
        & git rebase --abort 2>$null | Out-Null
        Write-Output "CONFLICT"
    } else {
        Write-Output "OFFLINE"
    }
    exit 0
}

# Modo sync: commita mudanças locais, SEMPRE faz pull --rebase antes do push
$Committed = $false
$Status = (& git status --porcelain 2>$null)
if (-not [string]::IsNullOrWhiteSpace(($Status -join ""))) {
    & git add -A 2>$null | Out-Null
    & git reset -q HEAD -- .agents/skills/prof-heitor 2>$null | Out-Null
    $Staged = (& git diff --cached --name-only 2>$null)
    if (-not [string]::IsNullOrWhiteSpace(($Staged -join ""))) {
        & git commit -m $Message --quiet 2>$null | Out-Null
        if ($LASTEXITCODE -eq 0) { $Committed = $true }
    }
}

# Sempre faz pull --rebase antes do push
$pullCode = Invoke-GitTimeout "-c http.lowSpeedLimit=1 -c http.lowSpeedTime=5 pull --rebase --quiet origin $Branch"
if ($pullCode -ne 0) {
    if ((Test-Path $RebaseMerge) -or (Test-Path $RebaseApply)) {
        & git rebase --abort 2>$null | Out-Null
        Write-Output "CONFLICT"
    } elseif ($Committed) {
        Write-Output "OFFLINE_COMMITTED"
    } else {
        Write-Output "OFFLINE"
    }
    exit 0
}

$Ahead = (& git rev-list --count "origin/$Branch..HEAD" 2>$null)
if (-not $Committed -and $Ahead -eq "0") {
    Write-Output "UP_TO_DATE"
    exit 0
}

$pushCode = Invoke-GitTimeout "-c http.lowSpeedLimit=1 -c http.lowSpeedTime=5 push --quiet origin $Branch"
if ($pushCode -eq 0) {
    Write-Output "SYNCED"
} else {
    Write-Output "OFFLINE_COMMITTED"
}

exit 0
