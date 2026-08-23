$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$extensions = @('.aux', '.log', '.out', '.toc', '.synctex.gz', '.fls', '.fdb_latexmk', '.xdv')

Get-ChildItem -LiteralPath $repoRoot -File -Recurse | Where-Object {
    $name = $_.Name
    $extensions | Where-Object { $name.EndsWith($_, [System.StringComparison]::OrdinalIgnoreCase) }
} | Remove-Item -Force

Write-Host 'Removed LaTeX intermediate files. PDFs were preserved.'
