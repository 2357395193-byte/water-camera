$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$htmlPath = Join-Path $root 'water-camera.html'

if (-not (Test-Path -LiteralPath $htmlPath)) {
  throw "Expected water-camera.html to exist"
}

$html = Get-Content -LiteralPath $htmlPath -Raw

function Assert-Contains($needle, $message) {
  if ($html.IndexOf($needle, [StringComparison]::OrdinalIgnoreCase) -lt 0) {
    throw $message
  }
}

Assert-Contains '<canvas id="glCanvas"' 'Missing WebGL canvas'
Assert-Contains 'getContext("webgl"' 'Must request WebGL1 context'
Assert-Contains '@mediapipe/hands@0.4' 'Missing MediaPipe Hands 0.4 CDN'
Assert-Contains 'createFramebuffer' 'Missing FBO setup'
Assert-Contains 'swapWaveTargets' 'Missing ping-pong FBO swap'
Assert-Contains 'capsuleSdf' 'Missing capsule SDF hand injection'
Assert-Contains 'laplacian' 'Missing Laplacian curvature term'
Assert-Contains 'fresnel' 'Missing Fresnel rendering term'
Assert-Contains 'chromatic' 'Missing chromatic dispersion term'
Assert-Contains 'LIQUID' 'Missing LIQUID mode UI'
Assert-Contains 'CRYSTAL' 'Missing CRYSTAL mode UI'
Assert-Contains 'cameraToggle' 'Missing camera toggle UI'
Assert-Contains 'shaderError' 'Missing readable shader error UI'
Assert-Contains 'step(' 'Expected branch-free step() usage'

if ($html -match 'uniform\s+int') {
  throw 'Shader uniforms must not use int'
}

Write-Host 'water-camera static requirements passed'
