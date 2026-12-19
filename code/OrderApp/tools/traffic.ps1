# Sends test traffic to OrderApp, so Application Insights has data to show.
#   .\tools\traffic.ps1 -Url https://<your web app>.azurewebsites.net -Minutes 5
# Most calls are /total. Every fifth call is the slow /receipt, and every tenth is a bad request (amount=abc).
param(
    [Parameter(Mandatory)][string]$Url,
    [int]$Minutes = 5)

$Url = $Url.TrimEnd('/')
$end = (Get-Date).AddMinutes($Minutes)
$calls = 0; $slow = 0; $bad = 0
while ((Get-Date) -lt $end) {
    $calls++
    $amount = Get-Random -Minimum 10 -Maximum 500
    try { Invoke-RestMethod "$Url/total?amount=$amount" | Out-Null } catch { }
    if ($calls % 5 -eq 0) {
        $slow++
        try { Invoke-RestMethod "$Url/receipt?amount=$amount" | Out-Null } catch { }
    }
    if ($calls % 10 -eq 0) {
        $bad++
        try { Invoke-RestMethod "$Url/total?amount=abc" | Out-Null } catch { }
    }
    if ($calls % 20 -eq 0) { Write-Host "$calls calls so far" }
    Start-Sleep -Milliseconds 500
}
Write-Host "Done: $calls calls to /total, $slow to /receipt, $bad bad requests."
