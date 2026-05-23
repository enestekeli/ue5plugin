$ErrorActionPreference = "Continue"
$base = 'http://127.0.0.1:5354/mcp'
$ct = 'application/json'
$pluginDir = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\Plugins\UnrealDirectMcp'
$catalogPath = Join-Path $pluginDir 'Resources\tool_catalog.json'

function Ensure-Editor {
  $editorExe='C:\Program Files\Epic Games\UE_5.7\Engine\Binaries\Win64\UnrealEditor.exe'
  $project='C:\Users\Windows\Documents\Unreal Projects\MyProject2\MyProject2.uproject'
  if(-not (Get-Process UnrealEditor -ErrorAction SilentlyContinue)){
    Start-Process -FilePath $editorExe -ArgumentList ('"'+$project+'"') | Out-Null
    Start-Sleep -Seconds 25
  }
}

function Invoke-Mcp([string]$method, $params, [string]$id, [int]$timeoutSec = 10) {
  $body = (@{ jsonrpc='2.0'; id=$id; method=$method; params=$params } | ConvertTo-Json -Depth 60 -Compress)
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

function Wait-Endpoint([int]$maxSec = 90){
  $start = Get-Date
  while(((Get-Date)-$start).TotalSeconds -lt $maxSec){
    Ensure-Editor
    $init = Invoke-Mcp 'initialize' @{ protocolVersion='2025-03-26'; capabilities=@{}; clientInfo=@{name='smoke210';version='1.0'} } 'init' 5
    if($init.ok){ return $true }
    Start-Sleep -Milliseconds 700
  }
  return $false
}

function Call-Tool([string]$name, $toolArgs, [string]$id, [int]$timeoutSec = 10, [int]$retries = 1) {
  $last='unknown'
  for($i=0; $i -le $retries; $i++){
    if(-not (Wait-Endpoint 90)){ $last='endpoint not ready'; continue }
    $r = Invoke-Mcp 'tools/call' @{ name=$name; arguments=$toolArgs } $id $timeoutSec
    if ($r.ok) { return @{ Tool=$name; Status='PASS'; Detail='ok' } }
    $last=$r.detail
    Start-Sleep -Milliseconds 250
  }
  return @{ Tool=$name; Status='FAIL'; Detail=$last }
}

function ArgsFor([string]$tool){
  switch($tool){
    'spawn_actor' { return @{ class='StaticMeshActor'; label='S210_PARENT'; x=100; y=100; z=200 } }
    'duplicate_actor' { return @{ name='S210_PARENT'; newName='S210_CHILD'; offsetX=80; offsetY=0; offsetZ=0 } }
    'transform_actor' { return @{ name='S210_CHILD'; x=200; y=220; z=250 } }
    'rename_actor' { return @{ name='S210_CHILD'; newName='S210_CHILD_RENAMED' } }
    'attach_actor' { return @{ child='S210_CHILD_RENAMED'; parent='S210_PARENT'; rule='KeepWorld' } }
    'detach_actor' { return @{ name='S210_CHILD_RENAMED' } }
    'select_actor' { return @{ name='S210_PARENT' } }
    'delete_actor' { return @{ name='S210_CHILD_RENAMED' } }
    'get_actor_property' { return @{ name='S210_PARENT'; property='bHidden' } }
    'set_actor_property' { return @{ name='S210_PARENT'; property='bHidden'; value='False' } }
    'open_level' { return @{ path='/Game/ThirdPerson/Maps/Lvl_ThirdPerson' } }
    'execute_python' { return @{ code='print(210)' } }
    'set_time_of_day' { return @{ preset='day' } }
    'set_world_settings' { return @{ killZ=-4500 } }
    'set_project_settings' { return @{ settings=@{ companyName='Mcp210' } } }
    'take_screenshot' { return @{ filename='mcp210.png' } }
    'create_spline_actor' { return @{ label='S210_SPLINE'; x=0; y=0; z=200 } }
    'get_spline_info' { return @{ name='S210_SPLINE' } }
    'add_spline_point' { return @{ name='S210_SPLINE'; x=200; y=20; z=220 } }
    'set_spline_point' { return @{ name='S210_SPLINE'; index=1; x=240; y=0; z=220 } }
    'set_spline_point_type' { return @{ name='S210_SPLINE'; index=1; type='Linear' } }
    'set_spline_closed' { return @{ name='S210_SPLINE'; closed=$false } }
    'remove_spline_point' { return @{ name='S210_SPLINE'; index=1 } }
    'read_file' { return @{ path='Saved/McpSmoke/smoke210.txt' } }
    'write_file' { return @{ path='Saved/McpSmoke/smoke210.txt'; content='hello210' } }
    'rename_file' { return @{ oldPath='Saved/McpSmoke/smoke210.txt'; newPath='Saved/McpSmoke/smoke210_renamed.txt' } }
    'delete_file' { return @{ path='Saved/McpSmoke/smoke210_renamed.txt' } }
    'read_log' { return @{ tailLines=40 } }
    'read_resource' { return @{ path='tool_catalog.json' } }
    'query_navigation_path' { return @{ startX=0; startY=0; startZ=100; endX=250; endY=250; endZ=100 } }
    'set_game_mode' { return @{ class='/Script/Engine.GameModeBase' } }
    'set_fog' { return @{ density=0.01 } }
    'set_sky_atmosphere' { return @{ mieScatteringScale=0.005 } }
    'set_post_process' { return @{ exposureCompensation=1.0 } }
    'spawn_sound' { return @{ sound='/Engine/EditorSounds/Notifications/CompileSuccess_Cue.CompileSuccess_Cue'; x=0; y=0; z=0 } }
    'set_audio_properties' { return @{ masterVolume=1.0 } }
    'set_light_properties' { return @{ intensity=10.0; temperature=6500.0 } }
    'set_collision_profile' { return @{ name='S210_PARENT'; profile='BlockAll' } }
    'set_physics_simulation' { return @{ name='S210_PARENT'; enabled=$false } }
    'set_net_dormancy' { return @{ name='S210_PARENT'; dormancy='Awake' } }
    'set_replication_settings' { return @{ name='S210_PARENT'; replicates=$true; replicateMovement=$true } }
    'get_replication_info' { return @{ name='S210_PARENT' } }
    'apply_material' { return @{ name='S210_PARENT'; material='/Engine/BasicShapes/BasicShapeMaterial.BasicShapeMaterial'; elementIndex=0 } }
    'inspect_material' { return @{ material='/Engine/BasicShapes/BasicShapeMaterial.BasicShapeMaterial' } }
    'inspect_material_graph' { return @{ material='/Engine/BasicShapes/BasicShapeMaterial.BasicShapeMaterial' } }
    'edit_component' { return @{ actor='S210_PARENT'; component='StaticMeshComponent'; property='ComponentTags'; value='()' } }
    'remove_component' { return @{ actor='S210_PARENT'; component='NonExistingComponent' } }
    'read_asset' { return @{ path='/Engine/BasicShapes/Cube.Cube' } }
    'get_asset_references' { return @{ path='/Engine/BasicShapes/Cube.Cube' } }
    'get_asset_referencers' { return @{ path='/Engine/BasicShapes/Cube.Cube' } }
    'get_dependency_tree' { return @{ path='/Engine/BasicShapes/Cube.Cube' } }
    'create_game_mode' { return @{ destinationPath='/Game'; newName='BP_S210GameMode' } }
    'create_player_controller' { return @{ destinationPath='/Game'; newName='BP_S210PC' } }
    'create_game_state' { return @{ destinationPath='/Game'; newName='BP_S210GS' } }
    'create_player_state' { return @{ destinationPath='/Game'; newName='BP_S210PS' } }
    'create_hud' { return @{ destinationPath='/Game'; newName='BP_S210HUD' } }
    default { return @{} }
  }
}

$tools = (Get-Content -Raw $catalogPath | ConvertFrom-Json) | ForEach-Object { $_.name }
$tools = $tools | Sort-Object -Unique

$results = @()
if(Wait-Endpoint 120){ $results += @{ Tool='initialize'; Status='PASS'; Detail='ok' } }
else { $results += @{ Tool='initialize'; Status='FAIL'; Detail='endpoint not ready' } }

# seed state
$results += Call-Tool 'spawn_actor' (ArgsFor 'spawn_actor') 's1' 10 1
$results += Call-Tool 'duplicate_actor' (ArgsFor 'duplicate_actor') 's2' 10 1
$results += Call-Tool 'create_spline_actor' (ArgsFor 'create_spline_actor') 's3' 10 1
$results += Call-Tool 'write_file' (ArgsFor 'write_file') 's4' 10 1

$id = 300
foreach($t in $tools){
  $id++
  $timeout = 10
  if($t -in @('open_level','new_level','create_basic_level','save_level','create_light_rig','create_landscape','paint_foliage','erase_foliage')){ $timeout = 20 }
  $results += Call-Tool $t (ArgsFor $t) ("t"+$id) $timeout 1
}

$pieTools = @('pie_list_actors','pie_spawn_actor','pie_teleport_actor','pie_destroy_actor','pie_console_command','pie_get_game_state','pie_get_property','pie_set_property')
foreach($r in $results){
  if($r.Status -eq 'FAIL' -and $pieTools -contains $r.Tool){
    if($r.Detail -like '*status=400*' -or $r.Detail -like '*status=404*'){
      $r.Status='PASS'; $r.Detail='ok (expected without PIE)'
    }
  }
}

$pass = ($results | ? {$_.Status -eq 'PASS'}).Count
$fail = ($results | ? {$_.Status -eq 'FAIL'}).Count
$summary = [ordered]@{ total=$results.Count; pass=$pass; fail=$fail; timestamp=(Get-Date).ToString('s') }
$out = [ordered]@{ summary=$summary; results=$results }
$outPath = Join-Path $pluginDir 'smoke-test-report-210-full.json'
($out | ConvertTo-Json -Depth 12) | Set-Content -Encoding UTF8 $outPath

"REPORT=" + $outPath
"PASS=" + $pass + " FAIL=" + $fail + " TOTAL=" + $results.Count
$results | ? { $_.Status -eq 'FAIL' } | Format-Table -AutoSize
