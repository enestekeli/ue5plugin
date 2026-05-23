$ErrorActionPreference = "Continue"
$base = 'http://localhost:5354/mcp'
$ct = 'application/json'

function Invoke-Mcp([string]$method, $params, [string]$id, [int]$timeoutSec = 10) {
  $bodyObj = @{ jsonrpc = '2.0'; id = $id; method = $method; params = $params }
  $body = $bodyObj | ConvertTo-Json -Depth 20 -Compress
  try {
    $resp = Invoke-WebRequest -UseBasicParsing -Uri $base -Method Post -ContentType $ct -Body $body -TimeoutSec $timeoutSec
    return @{ ok = $true; content = $resp.Content }
  } catch {
    return @{ ok = $false; error = $_.Exception.Message }
  }
}

function Wait-Endpoint([int]$tries = 10) {
  for($i=1; $i -le $tries; $i++) {
    $r = Invoke-Mcp 'initialize' @{ protocolVersion='2025-03-26'; capabilities=@{}; clientInfo=@{name='smoke';version='1.0'} } ("init-"+$i) 4
    if ($r.ok) { return $true }
    Start-Sleep -Seconds 2
  }
  return $false
}

function Test-Tool([string]$name, $args, [string]$id, [int]$timeoutSec = 10) {
  $r = Invoke-Mcp 'tools/call' @{ name = $name; arguments = $args } $id $timeoutSec
  if (-not $r.ok) { return @{ Tool=$name; Status='FAIL'; Detail=$r.error } }
  return @{ Tool=$name; Status='PASS'; Detail='ok' }
}

$results = @()
if (-not (Wait-Endpoint 12)) {
  $results += @{ Tool='initialize'; Status='FAIL'; Detail='endpoint not ready' }
} else {
  $results += @{ Tool='initialize'; Status='PASS'; Detail='ok' }
}

# setup
$results += Test-Tool 'spawn_actor' @{ class='StaticMeshActor'; label='SMOKE_PARENT'; x=111; y=222; z=333 } 'setup1'
$results += Test-Tool 'duplicate_actor' @{ name='SMOKE_PARENT'; newName='SMOKE_CHILD'; offsetX=50; offsetY=0; offsetZ=0 } 'setup2'

$batch1 = @(
  @{ n='get_level_info'; a=@{} },
  @{ n='get_level_actors'; a=@{ classFilter='StaticMeshActor' } },
  @{ n='spawn_actor'; a=@{ class='StaticMeshActor'; label='SMOKE_SPAWN'; x=10; y=20; z=30 } },
  @{ n='transform_actor'; a=@{ name='SMOKE_CHILD'; x=500; y=600; z=700 } },
  @{ n='duplicate_actor'; a=@{ name='SMOKE_PARENT'; newName='SMOKE_DUP2'; offsetX=60; offsetY=0; offsetZ=0 } },
  @{ n='rename_actor'; a=@{ name='SMOKE_DUP2'; newName='SMOKE_DUP2_RENAMED' } },
  @{ n='attach_actor'; a=@{ child='SMOKE_CHILD'; parent='SMOKE_PARENT'; rule='KeepWorld' } },
  @{ n='detach_actor'; a=@{ name='SMOKE_CHILD' } },
  @{ n='select_actor'; a=@{ name='SMOKE_PARENT' } },
  @{ n='delete_actor'; a=@{ name='SMOKE_DUP2_RENAMED' } }
)

$batch2 = @(
  @{ n='get_actor_property'; a=@{ name='SMOKE_PARENT'; property='bHidden' } },
  @{ n='set_actor_property'; a=@{ name='SMOKE_PARENT'; property='bHidden'; value='False' } },
  @{ n='get_project_info'; a=@{} },
  @{ n='save_level'; a=@{} },
  @{ n='execute_python'; a=@{ code='print(42)' } },
  @{ n='set_time_of_day'; a=@{ preset='day' } },
  @{ n='get_world_settings'; a=@{} },
  @{ n='set_world_settings'; a=@{ killZ=-4000 } },
  @{ n='get_project_settings'; a=@{} },
  @{ n='set_project_settings'; a=@{ settings=@{ companyName='SmokeCompany' } } }
)

$batch3 = @(
  @{ n='get_build_configuration'; a=@{} },
  @{ n='list_project_modules'; a=@{} },
  @{ n='get_map_check_errors'; a=@{} },
  @{ n='take_screenshot'; a=@{ filename='smoke_test.png' } },
  @{ n='open_level'; a=@{ path='/Game/ThirdPerson/Maps/Lvl_ThirdPerson' } },
  @{ n='new_level'; a=@{} },
  @{ n='create_basic_level'; a=@{} }
)

$allBatches = @($batch1, $batch2, $batch3)
$id = 100
foreach($batch in $allBatches){
  if (-not (Wait-Endpoint 6)) {
    foreach($t in $batch){
      $results += @{ Tool=$t.n; Status='FAIL'; Detail='endpoint not ready before batch' }
    }
    continue
  }
  foreach($t in $batch){
    $id++
    $timeout = 10
    if ($t.n -in @('new_level','create_basic_level','open_level')) { $timeout = 20 }
    $results += Test-Tool $t.n $t.a ("id"+$id) $timeout
  }
}

# cleanup best-effort
$null = Test-Tool 'delete_actor' @{ name='SMOKE_CHILD' } 'cl1'
$null = Test-Tool 'delete_actor' @{ name='SMOKE_PARENT' } 'cl2'
$null = Test-Tool 'delete_actor' @{ name='SMOKE_SPAWN' } 'cl3'

$pass = ($results | Where-Object { $_.Status -eq 'PASS' }).Count
$fail = ($results | Where-Object { $_.Status -eq 'FAIL' }).Count
$summary = [ordered]@{ total = $results.Count; pass = $pass; fail = $fail; timestamp = (Get-Date).ToString('s') }
$out = [ordered]@{ summary = $summary; results = $results }
$outPath = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\Plugins\UnrealDirectMcp\smoke-test-report.json'
($out | ConvertTo-Json -Depth 10) | Set-Content -Encoding UTF8 $outPath

"REPORT=" + $outPath
"PASS=" + $pass + " FAIL=" + $fail + " TOTAL=" + $results.Count
$results | Where-Object { $_.Status -eq 'FAIL' } | Format-Table -AutoSize
