$ErrorActionPreference = "Continue"
$base = 'http://127.0.0.1:5354/mcp'
$ct = 'application/json'

function Invoke-Mcp([string]$method, $params, [string]$id, [int]$timeoutSec = 5) {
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

function Test-Tool([string]$name, $toolArgs, [string]$id, [int]$timeoutSec = 5) {
  $r = Invoke-Mcp 'tools/call' @{ name=$name; arguments=$toolArgs } $id $timeoutSec
  if ($r.ok) { return @{ Tool=$name; Status='PASS'; Detail='ok' } }
  return @{ Tool=$name; Status='FAIL'; Detail=$r.detail }
}

$results=@()
$results += Test-Tool 'spawn_actor' @{ class='StaticMeshActor'; label='QA_PARENT'; x=100; y=100; z=200 } 'a1'
$results += Test-Tool 'duplicate_actor' @{ name='QA_PARENT'; newName='QA_CHILD'; offsetX=80; offsetY=0; offsetZ=0 } 'a2'
$results += Test-Tool 'transform_actor' @{ name='QA_CHILD'; x=300; y=300; z=260 } 'a3'
$results += Test-Tool 'rename_actor' @{ name='QA_CHILD'; newName='QA_CHILD_RENAMED' } 'a4'
$results += Test-Tool 'attach_actor' @{ child='QA_CHILD_RENAMED'; parent='QA_PARENT'; rule='KeepWorld' } 'a5'
$results += Test-Tool 'detach_actor' @{ name='QA_CHILD_RENAMED' } 'a6'
$results += Test-Tool 'select_actor' @{ name='QA_PARENT' } 'a7'
$results += Test-Tool 'get_actor_property' @{ name='QA_PARENT'; property='bHidden' } 'a8'
$results += Test-Tool 'set_actor_property' @{ name='QA_PARENT'; property='bHidden'; value='False' } 'a9'

$pass = ($results | ? {$_.Status -eq 'PASS'}).Count
$fail = ($results | ? {$_.Status -eq 'FAIL'}).Count
$path = 'C:\Users\Windows\Documents\Unreal Projects\MyProject2\Plugins\UnrealDirectMcp\smoke-test-actor-quick.json'
([ordered]@{summary=[ordered]@{total=$results.Count;pass=$pass;fail=$fail;timestamp=(Get-Date).ToString('s')};results=$results} | ConvertTo-Json -Depth 10) | Set-Content -Encoding UTF8 $path
"REPORT=" + $path
"PASS=" + $pass + " FAIL=" + $fail + " TOTAL=" + $results.Count
$results | ? {$_.Status -eq 'FAIL'} | Format-Table -AutoSize
