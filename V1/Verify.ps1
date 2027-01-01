#requires -Version 7.2
[CmdletBinding()]
param([switch]$Resume,[switch]$CheckOnly)
$ErrorActionPreference='Stop'
$PSNativeCommandUseErrorActionPreference=$false
$root=$PSScriptRoot
$src=Join-Path $root 'project'
$out=Join-Path $root 'build'
function Get-ProofDigest([string]$file) {
 $f=[System.IO.File]::OpenRead($file)
 try {return [System.Convert]::ToHexString([System.Security.Cryptography.SHA256]::HashData($f)).ToLowerInvariant()}
 finally {$f.Dispose()}
}
function Write-ProofStatus([string]$msg){
 $line="$(Get-Date -Format o) $msg"
 [System.IO.File]::AppendAllText((Join-Path $out 'timeline.log'),$line+[Environment]::NewLine)
 Write-Output $line
}
function Test-ProofAxioms([string]$file){
 $lines=@(Select-String -LiteralPath $file -SimpleMatch 'depends on axioms:' |ForEach-Object {$_.Line})
 if($lines.Count -ne 10){throw "Unexpected axiom count in $file"}
 foreach($th in $theorems) {
  if($lines -cnotcontains "'RectangleAudit.$th' depends on axioms: [propext, Classical.choice, Quot.sound]"){throw "Unexpected assumptions for $th"}
 }
}
$index=Join-Path $root 'Inputs.sha256'
$hash=Get-ProofDigest $index
$names=[System.Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
foreach($line in [IO.File]::ReadLines($index)){
 if($line -cnotmatch '^([a-f0-9]{64})  (.+)$'){throw 'Malformed manifest'}
 $rel=$Matches[2];$expected=$Matches[1]
 if([IO.Path]::IsPathRooted($rel) -or $rel -match '(^|[\\/])\.\.([\\/]|$)' -or !$names.Add($rel)){throw "Unsafe or duplicate member $rel"}
 $full=[IO.Path]::Combine($root,$rel)
 if((Get-ProofDigest $full) -cne $expected){throw "Input mismatch: $rel"}
}
$plan=@(Get-Content -LiteralPath "$root/order.txt")
$theorems=@(Get-Content -LiteralPath "$root/declarations.txt")
if($plan.Count -ne 2766 -or $plan[-1] -cne 'CompleteGrid' -or $theorems.Count -ne 10){throw 'Missing modules or claims'}
if((Get-ChildItem -LiteralPath $src -Filter '*.olean' -Recurse -File)){throw 'Unexpected project object in sources'}
foreach($unit in $plan){
 if($unit -notmatch '^[a-zA-Z0-9_]+$' -or !$names.Contains("project/$unit.lean")){throw "Invalid module $unit"}
 }
Write-Output "Checked $($names.Count) inputs. $($plan.Count) project modules. Manifest $hash"
if($CheckOnly){return}
if(!$IsWindows -or !$env:LEAN_PATH){throw 'Use lake env on Windows x64 from versions.'}
$rt=(& lean --print-prefix).Trim()
if($LASTEXITCODE -ne 0 -or ![IO.Path]::IsPathRooted($rt)){throw 'Missing toolchain'}
$lean=Join-Path $rt 'bin/lean.exe'
$checker=Join-Path $rt 'bin/leanchecker.exe'
if(!(Test-Path -LiteralPath $checker)){throw 'leanchecker.exe is required'}
$dirs=@($env:LEAN_PATH.Split(';') | Where-Object {$_} | ForEach-Object {[IO.Path]::GetFullPath($_,$PWD.Path)})
$libs=$dirs -join ';'
foreach($dir in $dirs){
 if(!(Test-Path -LiteralPath $dir -PathType Container)){continue}
 foreach($file in Get-ChildItem -LiteralPath $dir -File -Filter '*.olean'){
  if($names.Contains("project/$($file.BaseName).lean")){throw "Project object in dependency path: $file"}
 }
}
if(!$Resume){
 if(Test-Path -LiteralPath $out){throw 'build already exists. Use -Resume or extract a fresh copy.'}
 [void][IO.Directory]::CreateDirectory($out)
 [IO.File]::WriteAllText("$out/manifest.id",$hash)
}elseif(!(Test-Path -LiteralPath "$out/manifest.id") -or [IO.File]::ReadAllText("$out/manifest.id") -cne $hash){
 throw 'No matching checkpoint. Use a fresh extraction.'
}
$guard=[IO.File]::Open("$out/running.lock",'OpenOrCreate','ReadWrite','None')
try {
 foreach($dir in 'objects','logs','ok'){[void][IO.Directory]::CreateDirectory("$out/$dir")}
 $env:LEAN_SYSROOT=$rt
 $env:LEAN_PATH="$out\objects;$libs"
 $env:LEAN_SRC_PATH=$src
 $env:LEAN_NUM_THREADS='1'
 $env:PATH="$rt\bin;$env:PATH"
 Set-Location -LiteralPath $src
 $version=& $lean --version
 if($LASTEXITCODE -ne 0 -or $version -notmatch '4\.33\.1'){throw "Toolchain $version"}
 $prefix=(& $lean --print-prefix).Trim()
 if($LASTEXITCODE -ne 0 -or [IO.Path]::GetFullPath($prefix) -ne [IO.Path]::GetFullPath($rt)){throw "Wrong Lean prefix $prefix"}
 Write-ProofStatus "$version resume=$Resume root=$root"
 Write-ProofStatus "LEAN_PATH=$env:LEAN_PATH"
 & $lean -j 1 -R $root "$root/Probe.lean" *> "$out/Probe.log"
 if($LASTEXITCODE -ne 0){throw 'Library probe failed. Inspect build/Probe.log'}
 $i=0;$fresh=$false
 foreach($unit in $plan){
  $i++
  $obj="$out/objects/$unit.olean"
  $proof="$out/ok/$unit.json"
  $log="$out/logs/$unit.log"
  if(Test-Path -LiteralPath $proof){
   if($fresh){throw "Noncontiguous checkpoint at $unit"}
   $rec=Get-Content -LiteralPath $proof -Raw |ConvertFrom-Json
   if($rec.index -ne $i -or $rec.name -cne $unit -or $rec.object -cne (Get-ProofDigest $obj) -or $rec.log -cne (Get-ProofDigest $log)){
    throw "Invalid checkpoint at $unit"
   }
   continue
  }
  if(!$fresh){$fresh=$true;Write-ProofStatus "Starting $i/$($plan.Count) $unit"}
  $sw=[Diagnostics.Stopwatch]::StartNew()
  for($try=1;$try -le 3;$try++){
   try{
    & $lean -j 1 -o $obj "$unit.lean" *> $log
    $rc=$LASTEXITCODE
   }catch [System.Management.Automation.ApplicationFailedException]{
    if($try -eq 3 -or $_.Exception.Message -notmatch 'memory|記憶體|資源不足'){throw}
    Write-ProofStatus "$unit startup memory retry $try";Start-Sleep -Seconds 45;continue
   }
   if($rc -eq 0){break}
   if($try -eq 3 -or ($rc -gt 0 -and !(Select-String -LiteralPath $log -Pattern 'out of memory|failed to allocate|記憶體|bad_alloc'))){
    Write-ProofStatus "FAILED $i $unit code $rc"
    throw "Failed $unit. See $log"
   }
   Copy-Item -LiteralPath $log -Destination "$out/logs/$unit.$([DateTime]::UtcNow.Ticks).retry"
   Write-ProofStatus "$unit transient failure $rc retry $try";Start-Sleep -Seconds 45
  }
  if(!(Test-Path -LiteralPath $obj) -or (Select-String -LiteralPath $log -Pattern 'sorryAx|declaration uses .sorry.|ofReduceBool|trustCompiler|error:')){throw "Check $log"}
  if($unit -eq 'CompleteGrid'){Test-ProofAxioms $log}
  $row=[ordered]@{index=$i;name=$unit;object=(Get-ProofDigest $obj);log=(Get-ProofDigest $log);seconds=[Math]::Round($sw.Elapsed.TotalSeconds,3);time=(Get-Date -Format o)}
  $json=$row|ConvertTo-Json -Compress
  [IO.File]::WriteAllText("$proof.tmp",$json);[IO.File]::Move("$proof.tmp",$proof)
  [IO.File]::WriteAllText("$out/latest.tmp",$json);[IO.File]::Move("$out/latest.tmp","$out/latest.json",$true)
  Write-ProofStatus "PASS $i/$($plan.Count) $unit $($row.seconds)s"
 }
 Test-ProofAxioms "$out/logs/CompleteGrid.log"
 & $checker -v CompleteGrid *> "$out/replay.log"
 if($LASTEXITCODE -ne 0 -or !(Select-String -LiteralPath "$out/replay.log" -SimpleMatch 'replaying CompleteGrid')){throw 'Final kernel replay failed'}
 $result="PASS 2766 modules, 10 standard-only axiom checks, CompleteGrid replay. Manifest $hash"
 [IO.File]::WriteAllText("$out/PASS.txt",$result)
 Write-ProofStatus $result
}finally{$guard.Dispose()}


