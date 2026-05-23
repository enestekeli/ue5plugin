$ErrorActionPreference = "Continue"
$project = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\MyProject2.uproject'
$editorExe = 'C:\Program Files\Epic Games\UE_5.7\Engine\Binaries\Win64\UnrealEditor.exe'
$base = 'http://localhost:5354/mcp'
$ct = 'application/json'

function Ensure-Editor {
  $p = Get-Process UnrealEditor -ErrorAction SilentlyContinue
  if (-not $p) {
    Start-Process -FilePath $editorExe -ArgumentList ('"' + $project + '"') | Out-Null
    Start-Sleep -Seconds 4
  }
}

function Invoke-Mcp([string]$method, $params, [string]$id, [int]$timeoutSec = 6) {
  $body = (@{ jsonrpc='2.0'; id=$id; method=$method; params=$params } | ConvertTo-Json -Depth 40 -Compress)
  try {
    $resp = Invoke-WebRequest -UseBasicParsing -Uri $base -Method Post -ContentType $ct -Body $body -TimeoutSec $timeoutSec
    return @{ ok=$true; content=$resp.Content; detail='ok' }
  } catch {
    $msg = $_.Exception.Message
    $statusCode = ''
    $bodyText = ''
    if ($_.Exception.Response) {
      try { $statusCode = [int]$_.Exception.Response.StatusCode } catch {}
      try {
        $sr = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $bodyText = $sr.ReadToEnd(); $sr.Close()
      } catch {}
    }
    return @{ ok=$false; detail=("status=" + $statusCode + " error=" + $msg + " body=" + $bodyText) }
  }
}

function Wait-Endpoint([int]$maxSec = 20) {
  $start = Get-Date
  while (((Get-Date) - $start).TotalSeconds -lt $maxSec) {
    Ensure-Editor
    $r = Invoke-Mcp 'initialize' @{ protocolVersion='2025-03-26'; capabilities=@{}; clientInfo=@{name='quick';version='1.0'} } 'init' 3
    if ($r.ok) { return $true }
    Start-Sleep -Milliseconds 700
  }
  return $false
}

function Test-Tool([string]$name, $args, [string]$id, [int]$timeoutSec = 6, [int]$retries = 0) {
  $last = 'unknown'
  for($i=0; $i -le $retries; $i++) {
    if (-not (Wait-Endpoint 20)) { $last = 'endpoint not ready'; continue }
    $r = Invoke-Mcp 'tools/call' @{ name=$name; arguments=$args } $id $timeoutSec
    if ($r.ok) { return @{ Tool=$name; Status='PASS'; Detail='ok' } }
    $last = $r.detail
    Start-Sleep -Milliseconds 300
  }
  return @{ Tool=$name; Status='FAIL'; Detail=$last }
}

$results = @()
if (Wait-Endpoint 25) { $results += @{ Tool='initialize'; Status='PASS'; Detail='ok' } }
else { $results += @{ Tool='initialize'; Status='FAIL'; Detail='endpoint not ready' } }

# setup actor chain
$results += Test-Tool 'spawn_actor' @{ class='StaticMeshActor'; label='Q_PARENT'; x=100; y=100; z=200 } 's1' 6 0
$results += Test-Tool 'duplicate_actor' @{ name='Q_PARENT'; newName='Q_CHILD'; offsetX=80; offsetY=0; offsetZ=0 } 's2' 6 0

$tests = @(
  @{ n='transform_actor'; a=@{ name='Q_CHILD'; x=300; y=300; z=260 }; t=6 },
  @{ n='rename_actor'; a=@{ name='Q_CHILD'; newName='Q_CHILD_RENAMED' }; t=6 },
  @{ n='attach_actor'; a=@{ child='Q_CHILD_RENAMED'; parent='Q_PARENT'; rule='KeepWorld' }; t=6 },
  @{ n='detach_actor'; a=@{ name='Q_CHILD_RENAMED' }; t=6 },
  @{ n='select_actor'; a=@{ name='Q_PARENT' }; t=6 },
  @{ n='get_actor_property'; a=@{ name='Q_PARENT'; property='bHidden' }; t=6 },
  @{ n='set_actor_property'; a=@{ name='Q_PARENT'; property='bHidden'; value='False' }; t=6 },
  @{ n='open_level'; a=@{ path='/Game/ThirdPerson/Maps/Lvl_ThirdPerson' }; t=12 },
  @{ n='new_level'; a=@{}; t=12 },
  @{ n='create_basic_level'; a=@{}; t=12 }
)

$id=200
foreach($x in $tests){ $id++; $results += Test-Tool $x.n $x.a ("q"+$id) $x.t 0 }

# cleanup best effort
$null = Test-Tool 'delete_actor' @{ name='Q_CHILD_RENAMED' } 'c1' 6 0
$null = Test-Tool 'delete_actor' @{ name='Q_CHILD' } 'c2' 6 0
$null = Test-Tool 'delete_actor' @{ name='Q_PARENT' } 'c3' 6 0

$pass = ($results | ? { $_.Status -eq 'PASS' }).Count
$fail = ($results | ? { $_.Status -eq 'FAIL' }).Count
$path = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\Plugins\UnrealDirectMcp\smoke-test-report-quick.json'
([ordered]@{ summary=[ordered]@{ total=$results.Count; pass=$pass; fail=$fail; timestamp=(Get-Date).ToString('s') }; results=$results } | ConvertTo-Json -Depth 10) | Set-Content -Encoding UTF8 $path

"REPORT=" + $path
"PASS=" + $pass + " FAIL=" + $fail + " TOTAL=" + $results.Count
$results | ? { $_.Status -eq 'FAIL' } | Format-Table -AutoSize
