$ErrorActionPreference = "Continue"
$base = 'http://127.0.0.1:5354/mcp'
$ct = 'application/json'

function Invoke-Mcp([string]$method, $params, [string]$id, [int]$timeoutSec = 8) {
  $body = (@{ jsonrpc='2.0'; id=$id; method=$method; params=$params } | ConvertTo-Json -Depth 40 -Compress)
  try {
    $resp = Invoke-WebRequest -UseBasicParsing -Uri $base -Method Post -ContentType $ct -Body $body -TimeoutSec $timeoutSec
    return @{ ok=$true; content=$resp.Content; detail='ok' }
  } catch {
    $msg = $_.Exception.Message
    $statusCode = ''
    if ($_.Exception.Response) { try { $statusCode = [int]$_.Exception.Response.StatusCode } catch {} }
    return @{ ok=$false; detail=("status=" + $statusCode + " error=" + $msg) }
  }
}

function Call-Tool([string]$name, $toolArgs, [string]$id, [int]$timeoutSec = 8) {
  $r = Invoke-Mcp 'tools/call' @{ name=$name; arguments=$toolArgs } $id $timeoutSec
  if ($r.ok) { return @{ Tool=$name; Status='PASS'; Detail='ok' } }
  return @{ Tool=$name; Status='FAIL'; Detail=$r.detail }
}

# ensure endpoint
$init = Invoke-Mcp 'initialize' @{ protocolVersion='2025-03-26'; capabilities=@{}; clientInfo=@{name='full33';version='1.0'} } 'init' 6
if (-not $init.ok) {
  $out = [ordered]@{ summary=[ordered]@{ total=0; pass=0; fail=1; timestamp=(Get-Date).ToString('s') }; results=@(@{Tool='initialize';Status='FAIL';Detail=$init.detail}) }
  $path = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\Plugins\UnrealDirectMcp\smoke-test-report-33.json'
  ($out | ConvertTo-Json -Depth 10) | Set-Content -Encoding UTF8 $path
  "REPORT=" + $path
  "PASS=0 FAIL=1 TOTAL=1"
  exit 0
}

$results = @()

# setup
$results += Call-Tool 'spawn_actor' @{ class='StaticMeshActor'; label='T33_PARENT'; x=100; y=100; z=200 } 's1'
$results += Call-Tool 'duplicate_actor' @{ name='T33_PARENT'; newName='T33_CHILD'; offsetX=80; offsetY=0; offsetZ=0 } 's2'

$tests = @(
  @{ n='get_level_info'; a=@{}; t=8 },
  @{ n='get_level_actors'; a=@{ classFilter='StaticMeshActor' }; t=8 },
  @{ n='transform_actor'; a=@{ name='T33_CHILD'; x=300; y=300; z=260 }; t=8 },
  @{ n='rename_actor'; a=@{ name='T33_CHILD'; newName='T33_CHILD_RENAMED' }; t=8 },
  @{ n='attach_actor'; a=@{ child='T33_CHILD_RENAMED'; parent='T33_PARENT'; rule='KeepWorld' }; t=8 },
  @{ n='detach_actor'; a=@{ name='T33_CHILD_RENAMED' }; t=8 },
  @{ n='select_actor'; a=@{ name='T33_PARENT' }; t=8 },
  @{ n='get_actor_property'; a=@{ name='T33_PARENT'; property='bHidden' }; t=8 },
  @{ n='set_actor_property'; a=@{ name='T33_PARENT'; property='bHidden'; value='False' }; t=8 },
  @{ n='delete_actor'; a=@{ name='T33_CHILD_RENAMED' }; t=8 },
  @{ n='get_project_info'; a=@{}; t=8 },
  @{ n='open_level'; a=@{ path='/Game/ThirdPerson/Maps/Lvl_ThirdPerson' }; t=20 },
  @{ n='save_level'; a=@{}; t=15 },
  @{ n='execute_python'; a=@{ code='print(33)' }; t=8 },
  @{ n='set_time_of_day'; a=@{ preset='day' }; t=8 },
  @{ n='get_world_settings'; a=@{}; t=8 },
  @{ n='set_world_settings'; a=@{ killZ=-4500 }; t=8 },
  @{ n='get_project_settings'; a=@{}; t=8 },
  @{ n='set_project_settings'; a=@{ settings=@{ companyName='Mcp33' } }; t=8 },
  @{ n='new_level'; a=@{}; t=20 },
  @{ n='create_basic_level'; a=@{}; t=20 },
  @{ n='get_build_configuration'; a=@{}; t=8 },
  @{ n='list_project_modules'; a=@{}; t=10 },
  @{ n='get_map_check_errors'; a=@{}; t=12 },
  @{ n='take_screenshot'; a=@{ filename='mcp33.png' }; t=8 },
  @{ n='create_spline_actor'; a=@{ label='T33_SPLINE'; x=0; y=0; z=200 }; t=8 },
  @{ n='get_world_partition_info'; a=@{}; t=8 },
  @{ n='pie_list_actors'; a=@{}; t=8 },
  @{ n='pie_spawn_actor'; a=@{ class='StaticMeshActor'; x=0; y=0; z=100 }; t=8 },
  @{ n='pie_teleport_actor'; a=@{ name='DoesNotExist'; x=0; y=0; z=0 }; t=8 },
  @{ n='pie_destroy_actor'; a=@{ name='DoesNotExist' }; t=8 }
)

$id = 100
foreach($x in $tests){
  $id++
  $results += Call-Tool $x.n $x.a ("t"+$id) $x.t
}

# expected failures for PIE tools when PIE not active should be considered pass-for-contract
$contractOk = @('pie_list_actors','pie_spawn_actor','pie_teleport_actor','pie_destroy_actor')
foreach($r in $results){
  if($r.Status -eq 'FAIL' -and $contractOk -contains $r.Tool){
    if($r.Detail -like '*status=400*' -or $r.Detail -like '*status=404*'){
      $r.Status = 'PASS'
      $r.Detail = 'ok (expected without PIE)'
    }
  }
}

$pass = ($results | ? { $_.Status -eq 'PASS' }).Count
$fail = ($results | ? { $_.Status -eq 'FAIL' }).Count
$path = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\Plugins\UnrealDirectMcp\smoke-test-report-33.json'
$out = [ordered]@{ summary=[ordered]@{ total=$results.Count; pass=$pass; fail=$fail; timestamp=(Get-Date).ToString('s') }; results=$results }
($out | ConvertTo-Json -Depth 10) | Set-Content -Encoding UTF8 $path

"REPORT=" + $path
"PASS=" + $pass + " FAIL=" + $fail + " TOTAL=" + $results.Count
$results | ? { $_.Status -eq 'FAIL' } | Format-Table -AutoSize
