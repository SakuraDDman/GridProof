#requires -Version 7.2
# Read-only, local checks. No prover, rebuild, archive extraction, or network.
[CmdletBinding()]
param()
$ErrorActionPreference='Stop'
Push-Location $PSScriptRoot
try {
    foreach($name in 'PaperCheck.py','FiveStep.py','AuditGraphs.py'){
        python -B $name
        if($LASTEXITCODE -ne 0){throw "$name failed"}
    }
    python -B PaperCheck.py --tiny
    if($LASTEXITCODE -ne 0){throw 'Direct enumeration failed'}
    node Check.cjs
    if($LASTEXITCODE -ne 0){throw 'Recorded results or printed data differ'}
    'Quick checks passed. Uses saved low-height data. No kernel replay or full rebuild.'
} finally {Pop-Location}
