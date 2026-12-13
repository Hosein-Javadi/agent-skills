[CmdletBinding()]
param(
    [ValidateSet('Codex', 'SharedAgents', 'ChatOnSteroids', 'Antigravity')]
    [string[]]$Targets = @('Codex', 'SharedAgents', 'ChatOnSteroids', 'Antigravity')
)

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot
$tempRoot = $null

try {
    if ([string]::IsNullOrWhiteSpace($repoRoot) -or -not (Test-Path (Join-Path $repoRoot 'skills\frontend-design\SKILL.md'))) {
        $tempRoot = Join-Path ([IO.Path]::GetTempPath()) ('portable-agent-skills-' + [guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
        $archive = Join-Path $tempRoot 'repo.zip'
        $extract = Join-Path $tempRoot 'extract'
        $url = 'https://github.com/Hosein-Javadi/agent-skills/archive/refs/heads/main.zip'
        Write-Host 'Downloading Portable Agent Skills...' -ForegroundColor Cyan
        Invoke-WebRequest -Uri $url -OutFile $archive
        Expand-Archive -LiteralPath $archive -DestinationPath $extract -Force
        $repoRoot = Join-Path $extract 'agent-skills-main'
    }

    $sourceRoot = Join-Path $repoRoot 'skills'
    $skillNames = @('frontend-design', 'deep-research')
    foreach ($skillName in $skillNames) {
        $sourceSkill = Join-Path $sourceRoot $skillName
        if (-not (Test-Path (Join-Path $sourceSkill 'SKILL.md'))) {
            throw "The source Skill is incomplete: $sourceSkill"
        }
    }

    $userHome = $env:USERPROFILE
    $destinations = @{
        Codex = Join-Path $userHome '.codex\skills'
        SharedAgents = Join-Path $userHome '.agents\skills'
        ChatOnSteroids = Join-Path $env:APPDATA 'chat-on-steroids\skills'
        Antigravity = Join-Path $userHome '.gemini\antigravity\skills'
    }

    foreach ($target in $Targets) {
        $destinationRoot = $destinations[$target]
        New-Item -ItemType Directory -Path $destinationRoot -Force | Out-Null
        foreach ($skillName in $skillNames) {
            $sourceSkill = Join-Path $sourceRoot $skillName
            $destinationSkill = Join-Path $destinationRoot $skillName
            New-Item -ItemType Directory -Path $destinationSkill -Force | Out-Null
            Get-ChildItem -LiteralPath $sourceSkill -Force | Copy-Item -Destination $destinationSkill -Recurse -Force
            if (-not (Test-Path (Join-Path $destinationSkill 'SKILL.md'))) {
                throw "Install verification failed: $destinationSkill"
            }
        }
        Write-Host "Installed: $target -> $destinationRoot" -ForegroundColor Green
    }

    Write-Host 'Done. Restart the relevant agent app/session to load the Skills.' -ForegroundColor Cyan
}
finally {
    if ($tempRoot -and (Test-Path $tempRoot)) {
        Remove-Item -LiteralPath $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}


