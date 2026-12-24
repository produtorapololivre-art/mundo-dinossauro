# Extrai os prompts do arquivo conteudo/upsell-100-desenhos.md e gera
# produto/desenhos/prompts-100-desenhos.json
# Uso:  powershell -ExecutionPolicy Bypass -File .\extrair-prompts.ps1
$ErrorActionPreference = 'Stop'

$root = (Get-Item $PSScriptRoot).Parent.Parent.FullName
$mdPath = Join-Path $root 'conteudo\upsell-100-desenhos.md'
$outPath = Join-Path $PSScriptRoot 'prompts-100-desenhos.json'

if (-not (Test-Path $mdPath)) { throw "Arquivo nao encontrado: $mdPath" }

# Sufixo aplicado a todos os prompts (o JSON e gravado em UTF-8)
$sufixo = 'Ilustração em linha para colorir, traço preto grosso e contínuo, áreas amplas para colorir, sem preenchimento, sem sombras, fundo branco, sem texto, A4 retrato, estilo cartum infantil para 5 a 8 anos, 100% original, sem personagens de franquias.'
$negativo = 'cor, sombreado, gradiente, textura realista, texto, moldura, personagens de desenhos animados, logotipos, violência, dentes assustadores'

$items = New-Object System.Collections.Generic.List[object]
$linhas = Get-Content -Path $mdPath -Encoding UTF8
foreach ($linha in $linhas) {
  if ($linha -match '^\|\s*(\d{3})\s*\|([^|]*)\|([^|]*)\|([^|]*)\|\s*$') {
    $id = [int]$Matches[1]
    $titulo = $Matches[2].Trim()
    $cena = $Matches[3].Trim()
    $prompt = $Matches[4].Trim()
    if ($id -ge 1 -and $id -le 100 -and $titulo -ne 'Título') {
      $items.Add([pscustomobject]@{
        id = $id
        titulo = $titulo
        especie_cena = $cena
        prompt = $prompt
        prompt_completo = ($prompt + '; ' + $sufixo)
        prompt_negativo = $negativo
      })
    }
  }
}

$items = $items | Sort-Object id -Unique
if ($items.Count -ne 100) {
  throw "Esperava 100 desenhos, encontrei $($items.Count). Verifique a tabela em $mdPath"
}

$json = $items | ConvertTo-Json -Depth 4
[System.IO.File]::WriteAllText($outPath, $json, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "OK: $($items.Count) prompts gravados em $outPath"
