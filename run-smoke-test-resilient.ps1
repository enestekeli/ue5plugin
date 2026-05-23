$ErrorActionPreference = "Continue"
$project = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\MyProject2.uproject'
$editorExe = 'C:\Program Files\Epic Games\UE_5.7\Engine\Binaries\Win64\UnrealEditor.exe'
$base = 'http://localhost:5354/mcp'
$ct = 'application/json'

function Ensure-Editor {
  $p = Get-Process UnrealEditor -ErrorAction SilentlyContinue
  if (-not $p) {
    Start-Process -FilePath $editorExe -ArgumentList ('"' + $project + '"') | Out-Null
    Start-Sleep -Seconds 5
  }
}

function Invoke-Mcp([string]$method, $params, [string]$id, [int]$timeoutSec = 10) {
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
        $bodyText = $sr.ReadToEnd()
        $sr.Close()
      } catch {}
    }
    return @{ ok=$false; error=$msg; status=$statusCode; body=$bodyText; detail=("status=" + $statusCode + " error=" + $msg + " body=" + $bodyText) }
  }
}

function Wait-Endpoint([int]$maxSec = 120) {
  $start = Get-Date
  while (((Get-Date) - $start).TotalSeconds -lt $maxSec) {
    Ensure-Editor
    $r = Invoke-Mcp 'initialize' @{ protocolVersion='2025-03-26'; capabilities=@{}; clientInfo=@{name='resilient';version='1.0'} } 'init' 4
    if ($r.ok) { return $true }
    Start-Sleep -Seconds 2
  }
  return $false
}

function Test-Tool([string]$name, $toolArgs, [string]$id, [int]$timeoutSec = 10, [int]$retries = 2) {
  $lastDetail = 'unknown'
  for($i=0; $i -le $retries; $i++) {
    if (-not (Wait-Endpoint 60)) {
      $lastDetail = 'endpoint not ready'
      continue
    }
    $r = Invoke-Mcp 'tools/call' @{ name=$name; arguments=$toolArgs } $id $timeoutSec
    if ($r.ok) { return @{ Tool=$name; Status='PASS'; Detail='ok' } }
    $lastDetail = $r.detail
    Start-Sleep -Seconds 1
  }
  return @{ Tool=$name; Status='FAIL'; Detail=('request failed after retries; ' + $lastDetail) }
}

$results = @()
if (Wait-Endpoint 120) { $results += @{ Tool='initialize'; Status='PASS'; Detail='ok' } }
else { $results += @{ Tool='initialize'; Status='FAIL'; Detail='endpoint not ready' } }

# setup
$results += Test-Tool 'spawn_actor' @{ class='StaticMeshActor'; label='RS_PARENT'; x=100; y=100; z=200 } 's1'
$results += Test-Tool 'duplicate_actor' @{ name='RS_PARENT'; newName='RS_CHILD'; offsetX=80; offsetY=0; offsetZ=0 } 's2'

$stable = @(
  @{ n='get_level_info'; a=@{}; t=10 },
  @{ n='get_level_actors'; a=@{ classFilter='StaticMeshActor' }; t=10 },
  @{ n='spawn_actor'; a=@{ class='StaticMeshActor'; label='RS_SPAWN'; x=20; y=20; z=20 }; t=10 },
  @{ n='transform_actor'; a=@{ name='RS_CHILD'; x=300; y=300; z=260 }; t=10 },
  @{ n='rename_actor'; a=@{ name='RS_CHILD'; newName='RS_CHILD_RENAMED' }; t=10 },
  @{ n='attach_actor'; a=@{ child='RS_CHILD_RENAMED'; parent='RS_PARENT'; rule='KeepWorld' }; t=10 },
  @{ n='detach_actor'; a=@{ name='RS_CHILD_RENAMED' }; t=10 },
  @{ n='select_actor'; a=@{ name='RS_PARENT' }; t=10 },
  @{ n='get_actor_property'; a=@{ name='RS_PARENT'; property='bHidden' }; t=10 },
  @{ n='set_actor_property'; a=@{ name='RS_PARENT'; property='bHidden'; value='False' }; t=10 },
  @{ n='get_project_info'; a=@{}; t=10 },
  @{ n='save_level'; a=@{}; t=20 },
  @{ n='execute_python'; a=@{ code='print(99)' }; t=10 },
  @{ n='set_time_of_day'; a=@{ preset='day' }; t=10 },
  @{ n='get_world_settings'; a=@{}; t=10 },
  @{ n='set_world_settings'; a=@{ killZ=-4500 }; t=10 },
  @{ n='get_project_settings'; a=@{}; t=10 },
  @{ n='set_project_settings'; a=@{ settings=@{ companyName='ResilientSmoke' } }; t=10 },
  @{ n='get_build_configuration'; a=@{}; t=10 },
  @{ n='list_project_modules'; a=@{}; t=15 },
  @{ n='get_map_check_errors'; a=@{}; t=15 },
  @{ n='take_screenshot'; a=@{ filename='resilient_smoke.png' }; t=10 }
)

$disruptive = @(
  @{ n='open_level'; a=@{ path='/Game/ThirdPerson/Maps/Lvl_ThirdPerson' }; t=25 },
  @{ n='new_level'; a=@{}; t=25 },
  @{ n='create_basic_level'; a=@{}; t=25 }
)

$id=100
foreach($x in $stable){ $id++; $results += Test-Tool $x.n $x.a ("st"+$id) $x.t 2 }
foreach($x in $disruptive){ $id++; $results += Test-Tool $x.n $x.a ("dp"+$id) $x.t 2 }

# cleanup best-effort
$null = Test-Tool 'delete_actor' @{ name='RS_CHILD_RENAMED' } 'c1' 10 1
$null = Test-Tool 'delete_actor' @{ name='RS_PARENT' } 'c2' 10 1
$null = Test-Tool 'delete_actor' @{ name='RS_SPAWN' } 'c3' 10 1

$pass = ($results | ? { $_.Status -eq 'PASS' }).Count
$fail = ($results | ? { $_.Status -eq 'FAIL' }).Count
$out = [ordered]@{ summary = [ordered]@{ total=$results.Count; pass=$pass; fail=$fail; timestamp=(Get-Date).ToString('s') }; results=$results }
$path = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\Plugins\UnrealDirectMcp\smoke-test-report-resilient.json'
($out | ConvertTo-Json -Depth 10) | Set-Content -Encoding UTF8 $path

"REPORT=" + $path
"PASS=" + $pass + " FAIL=" + $fail + " TOTAL=" + $results.Count
$results | ? { $_.Status -eq 'FAIL' } | Format-Table -AutoSize
