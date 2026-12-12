# Roda o prompt v1 com os 3 exemplos fictícios no Ollama local e salva os resultados.
# Uso (na pasta do repositório): powershell -ExecutionPolicy Bypass -File testes\rodar_v1.ps1

$ErrorActionPreference = 'Stop'
$raiz   = Split-Path $PSScriptRoot -Parent
$modelo = 'qwen3.5:4b-q4_K_M'

# Lê o prompt do bloco ```text de prompts/prompt_v1.md
$md = [IO.File]::ReadAllText((Join-Path $raiz 'prompts\prompt_v1.md'), [Text.Encoding]::UTF8)
$prompt = [regex]::Match($md, '(?s)```text\r?\n(.*?)\r?\n```').Groups[1].Value

$exemplos = @(
  'Boa noite! Desde ontem não consigo entrar no ambiente virtual, aparece "usuário ou senha inválidos" mesmo depois de redefinir a senha. Tenho atividade para entregar sexta.',
  'oi, o boleto de dezembro veio com valor errado, maior q o normal. aproveitando, preciso de uma declaração de matrícula pro estágio, como faço?',
  'Tirei 4,5 na prova de Estatística e tenho certeza que a questão 3 foi corrigida errado, minha resposta está igual ao gabarito. Se eu reprovar perco a bolsa. Peço que revisem minha nota com urgência.'
)

$saida = @("# Resultados — prompt v1", "", "Modelo: ``$modelo`` · temperatura 0 · thinking desligado · rodado em $(Get-Date -Format 'dd/MM/yyyy HH:mm')", "")
$i = 0
foreach ($msg in $exemplos) {
  $i++
  $corpo = @{
    model   = $modelo
    prompt  = $prompt.Replace('{mensagem}', $msg)
    stream  = $false
    think   = $false
    options = @{ temperature = 0 }
  } | ConvertTo-Json -Depth 5
  $resp = Invoke-WebRequest -Uri 'http://localhost:11434/api/generate' -Method Post -UseBasicParsing `
          -ContentType 'application/json; charset=utf-8' -Body ([Text.Encoding]::UTF8.GetBytes($corpo))
  $texto = [Text.Encoding]::UTF8.GetString($resp.RawContentStream.ToArray())
  $r = $texto | ConvertFrom-Json
  $saida += "## Exemplo $i", "", "**Mensagem:** $msg", "", '```json', $r.response.Trim(), '```', ""
}
[IO.File]::WriteAllText((Join-Path $raiz 'testes\resultados_v1.md'), ($saida -join "`n"), (New-Object Text.UTF8Encoding $false))
Write-Output ($saida -join "`n")
