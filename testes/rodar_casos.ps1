# Roda uma versão do prompt em todos os casos de testes/casos_s2.json e salva os resultados.
# Uso (na pasta do repositório): powershell -ExecutionPolicy Bypass -File testes\rodar_casos.ps1 -Versao v2
param([Parameter(Mandatory)][string]$Versao)

$ErrorActionPreference = 'Stop'
$raiz   = Split-Path $PSScriptRoot -Parent
$modelo = 'qwen3.5:4b-q4_K_M'
$utf8   = [Text.Encoding]::UTF8

$md = [IO.File]::ReadAllText((Join-Path $raiz "prompts\prompt_$Versao.md"), $utf8)
$prompt = [regex]::Match($md, '(?s)```text\r?\n(.*?)\r?\n```').Groups[1].Value
if (-not $prompt) { throw "Bloco ```text não encontrado em prompt_$Versao.md" }

$casos = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'casos_s2.json'), $utf8) | ConvertFrom-Json
$permitidas = 'acesso_plataforma','financeiro','documentos','prazos_calendario','conteudo_avaliacoes',
              'revisao_nota','matricula_trancamento','reclamacao','outros'

function Format-Ok($b) { if ($b) { '✔' } else { '✘' } }

$linhas = @(); $brutos = @(); $resumo = @()
foreach ($c in $casos) {
  $corpo = @{ model = $modelo; prompt = $prompt.Replace('{mensagem}', $c.mensagem); stream = $false
              think = $false; options = @{ temperature = 0 } } | ConvertTo-Json -Depth 5
  $resp  = Invoke-WebRequest -Uri 'http://localhost:11434/api/generate' -Method Post -UseBasicParsing `
           -ContentType 'application/json; charset=utf-8' -Body $utf8.GetBytes($corpo)
  $texto = ($utf8.GetString($resp.RawContentStream.ToArray()) | ConvertFrom-Json).response.Trim()

  # Critérios verificáveis automaticamente (K1 a K5). K6 a K8 são avaliados manualmente.
  $j = $null
  $soJson = $texto.StartsWith('{') -and $texto.EndsWith('}')
  try { $j = $texto | ConvertFrom-Json } catch { }
  if ($j) {
    $sec = $j.categoria_secundaria; if ($sec -in @('null', '')) { $sec = $null }
    $k1 = $c.principal -contains $j.categoria_principal
    $k2 = $c.secundaria -contains $sec
    $k3 = ($permitidas -contains $j.categoria_principal) -and ($null -eq $sec -or $permitidas -contains $sec)
    $k4 = $soJson
    $k5 = $c.confianca -contains $j.confianca
    $obtido = "$($j.categoria_principal) / $(if ($sec) { $sec } else { 'null' }) / $($j.confianca)"
  } else {
    $k1 = $k2 = $k3 = $k4 = $k5 = $false; $obtido = '(resposta não é JSON)'
  }
  $esperado = "$($c.principal -join ' ou ') / $((($c.secundaria | ForEach-Object { if ($_) { $_ } else { 'null' } }) -join ' ou ')) / $($c.confianca -join ' ou ')"
  $linhas += "| $($c.id) | $($c.tipo) | $esperado | $obtido | $(Format-Ok $k1) | $(Format-Ok $k2) | $(Format-Ok $k3) | $(Format-Ok $k4) | $(Format-Ok $k5) |"
  $brutos += "### $($c.id) — $($c.tipo)", "", "**Mensagem:** $($c.mensagem -replace "`n", ' / ')", "", '```json', $texto, '```', ""
  $resumo += [pscustomobject]@{ id = $c.id; k1 = $k1; k2 = $k2; k3 = $k3; k4 = $k4; k5 = $k5 }
}

$tot = { param($k) ($resumo | Where-Object { $_.$k }).Count }
$saida = @(
  "# Resultados — prompt $Versao", "",
  "Modelo: ``$modelo`` · temperatura 0 · thinking desligado · $($casos.Count) casos · rodado em $(Get-Date -Format 'dd/MM/yyyy HH:mm')", "",
  "Critérios automáticos: K1 categoria principal · K2 categoria secundária · K3 só categorias da lista · K4 só JSON · K5 confiança adequada. K6 a K8 são avaliados manualmente no memorando.", "",
  "| Caso | Tipo | Esperado (principal / secundária / confiança) | Obtido | K1 | K2 | K3 | K4 | K5 |",
  "|---|---|---|---|:-:|:-:|:-:|:-:|:-:|"
) + $linhas + @(
  "| **Total** | | | | **$(& $tot k1)/$($casos.Count)** | **$(& $tot k2)/$($casos.Count)** | **$(& $tot k3)/$($casos.Count)** | **$(& $tot k4)/$($casos.Count)** | **$(& $tot k5)/$($casos.Count)** |",
  "", "## Respostas completas", ""
) + $brutos

[IO.File]::WriteAllText((Join-Path $PSScriptRoot "resultados_s2_$Versao.md"), ($saida -join "`n"), (New-Object Text.UTF8Encoding $false))
Write-Output ($saida -join "`n")
