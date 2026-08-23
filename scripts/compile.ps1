$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$xelatex = Get-Command xelatex -ErrorAction SilentlyContinue

if (-not $xelatex) {
    $candidates = foreach ($drive in @('C:', 'D:', 'E:', 'F:')) {
        $texLiveRoot = Join-Path $drive 'texlive'
        if (Test-Path -LiteralPath $texLiveRoot) {
            Get-ChildItem -LiteralPath $texLiveRoot -Directory -ErrorAction SilentlyContinue |
                Sort-Object Name -Descending |
                ForEach-Object {
                    Join-Path $_.FullName 'bin\windows\xelatex.exe'
                } |
                Where-Object { Test-Path -LiteralPath $_ }
        }
    }

    $candidate = $candidates | Select-Object -First 1
    if (-not $candidate) {
        throw 'xelatex was not found. Install TeX Live or add its bin directory to PATH.'
    }

    $xelatexPath = $candidate
}
else {
    $xelatexPath = $xelatex.Source
}

function Invoke-XeLaTeX {
    param(
        [Parameter(Mandatory = $true)][string]$WorkingDirectory,
        [Parameter(Mandatory = $true)][string]$FileName
    )

    Push-Location -LiteralPath $WorkingDirectory
    try {
        1..2 | ForEach-Object {
            & $xelatexPath -interaction=nonstopmode -halt-on-error $FileName
            if ($LASTEXITCODE -ne 0) {
                throw "XeLaTeX failed for $FileName"
            }
        }
    }
    finally {
        Pop-Location
    }
}

$templateDir = Join-Path $repoRoot 'assets\latex'
$demoDir = Join-Path $repoRoot 'examples\density-demo'

Invoke-XeLaTeX -WorkingDirectory $templateDir -FileName 'physics-handout-template.tex'
Invoke-XeLaTeX -WorkingDirectory $demoDir -FileName 'density-demo-student.tex'
Invoke-XeLaTeX -WorkingDirectory $demoDir -FileName 'density-demo-teacher.tex'

Write-Host 'Compiled template preview and both demo editions.'
