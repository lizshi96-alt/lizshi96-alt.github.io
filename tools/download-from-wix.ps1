# Copies the profile photo and all evaluation PDFs from the old Wix site
# into this website folder, so the new site no longer depends on Wix.
# Run this BEFORE deleting the Wix site:
#   powershell -ExecutionPolicy Bypass -File tools\download-from-wix.ps1

$root = Split-Path -Parent $PSScriptRoot
$base = 'https://www.xiaolinshi.info/_files/ugd/540fb5_'

$files = [ordered]@{
  'images/profile.jpg' = 'https://static.wixstatic.com/media/540fb5_55fcc6ee3bda48a8afff7823d814bcff~mv2.jpg'

  # Northeastern TRACE evaluations
  'files/evaluations/nu-econ2560-fall2021.pdf'     = $base + '71f1ec6e0b694b339441f14938cb591d.pdf'
  'files/evaluations/nu-econ2560-spring2021.pdf'   = $base + '127399fc34b641ecbaef86eb21f2358a.pdf'
  'files/evaluations/nu-econ2560-summer2022.pdf'   = $base + 'c4d4132c5fab4e31ad4ada31c44dd8e7.pdf'
  'files/evaluations/nu-econ2560-fall2020.pdf'     = $base + '2c5bae8b1a2347e7b9e2a080f494ab78.pdf'
  'files/evaluations/nu-econ2560-spring2020.pdf'   = $base + 'c77f9b482fb143b3b1c966002c02bf61.pdf'
  'files/evaluations/nu-econ5110-fall2021.pdf'     = $base + 'bf22986f1d5c46d7a19ac0aed9afb0e4.pdf'
  'files/evaluations/nu-econ2316-summer2022.pdf'   = $base + '6d892e0b85ea43399da6a054b2e30466.pdf'
  'files/evaluations/nu-mgsc2301-spring2021.pdf'   = $base + '30cbe39cba1c4c66bcc2baccf90ce093.pdf'
  'files/evaluations/nu-econ1116-summer2-2020.pdf' = $base + '665e13b3bc7a409989f2decd6e69860a.pdf'
  'files/evaluations/nu-econ1116-summer1-2020.pdf' = $base + 'ca5e23e08b44435fa97dd77d1a640842.pdf'

  # Bentley SETS evaluations
  'files/evaluations/bentley-ec111-spring2020-a.pdf' = $base + 'fbf20044cb0642e3b61f03ed216fa331.pdf'
  'files/evaluations/bentley-ec111-spring2020-b.pdf' = $base + '4e8571517793421aa580a9ca4fb51c34.pdf'

  # Student comments
  'files/comments/nu-econometrics-spring2020-a.pdf'  = $base + 'cb861391a1ef4566a225e09ecbcd4f54.pdf'
  'files/comments/nu-econometrics-spring2020-b.pdf'  = $base + '6ddd4813dd7f4a76a5a076dcf140af1d.pdf'
  'files/comments/nu-econometrics-fall2020-a.pdf'    = $base + 'd31cefe45f2645b3b09fc68203943051.pdf'
  'files/comments/nu-econometrics-fall2020-b.pdf'    = $base + '840e0eceaf714692abd824e1a7407f14.pdf'
  'files/comments/nu-econometrics-summer2022.pdf'    = $base + '10e5374dcc324ce7bb15ef4c01842568.pdf'
  'files/comments/nu-business-statistics-fall2020.pdf' = $base + '64b09fde17bb4b3c8a7d61ab7c64a6bf.pdf'
  'files/comments/nu-summer1-2020.pdf'               = $base + '8051ac4796194ea58e835b8caed0d6c0.pdf'
  'files/comments/nu-summer2-2020.pdf'               = $base + '8e0eda447b004bd69dba582e9201e602.pdf'
  'files/comments/nu-grad-micro-fall2021.pdf'        = $base + '8d6d1f9e549747f8a85be2b24666f2b4.pdf'
  'files/comments/nu-micro-theory-summer2022.pdf'    = $base + 'bde9603697bc44f28f68dd2784322d99.pdf'
  'files/comments/bentley-gb213-fall2020.pdf'        = $base + '9a0f097903064495a942059ce52d4190.pdf'
}

$ok = 0; $fail = 0
foreach ($rel in $files.Keys) {
  $dest = Join-Path $root $rel
  New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
  try {
    Invoke-WebRequest -Uri $files[$rel] -OutFile $dest -UseBasicParsing -ErrorAction Stop
    Write-Host "OK    $rel  ($([math]::Round((Get-Item $dest).Length/1KB)) KB)"
    $ok++
  } catch {
    Write-Host "FAIL  $rel  -> $($_.Exception.Message)" -ForegroundColor Red
    $fail++
  }
}
Write-Host "`nDone: $ok downloaded, $fail failed."
