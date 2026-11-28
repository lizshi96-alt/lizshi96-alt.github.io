# Copies the photo, images, evaluation PDFs and lecture notes from the old
# Wix site into this website folder, so the new site no longer depends on Wix.
# (The students' thank-you video was downloaded separately into videos/.)
# Run this BEFORE deleting the Wix site:
#   powershell -ExecutionPolicy Bypass -File tools\download-from-wix.ps1 [-OnlyMissing]
param([switch]$OnlyMissing)   # skip files that are already downloaded

$root = Split-Path -Parent $PSScriptRoot
$base = 'https://www.xiaolinshi.info/_files/ugd/540fb5_'
$img  = 'https://static.wixstatic.com/media/'
# Resize on Wix's side to a sensible web size and convert to JPEG
$fit  = '/v1/fit/w_900,h_900,q_85/image.jpg'
$ProgressPreference = 'SilentlyContinue'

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

  # Teaching page card images
  'images/teaching/northeastern.jpg'      = $img + '540fb5_586d6f0b6c4c49298013083de246f398~mv2.jpg' + $fit
  'images/teaching/academic-success.jpg'  = $img + '540fb5_b924441ae37749669dea9beda7ea075e~mv2.jpg' + $fit
  'images/teaching/bentley.jpg'           = $img + '540fb5_adfadea43ab04629ac4f60c37b442edb~mv2.jpg' + $fit
  'images/teaching/evaluations.jpg'       = $img + '540fb5_79c39b2959ac43a39860e3a5725c72c5~mv2.jpg' + $fit

  # Course thumbnails
  'images/courses/econometrics.jpg'         = $img + '540fb5_67bba98a6d22457f95e1d57ae6cad92c~mv2.jpeg' + $fit
  'images/courses/grad-micro.jpg'           = $img + '540fb5_2e3a66141b424c7fb512dbaf4a289f83~mv2.jpg' + $fit
  'images/courses/micro-theory.jpg'         = $img + '540fb5_4b3671766025424f85f5e67351a201ed~mv2.png' + $fit
  'images/courses/information-analysis.jpg' = $img + '540fb5_63cdc0c6324d4c5bae8729ca236dc9ee~mv2.jpg' + $fit
  'images/courses/principles-micro.jpg'     = $img + '540fb5_1b99c3d4d3884b25b005308525e6a57e~mv2.jpg' + $fit
  'images/courses/statistics.jpg'           = $img + '540fb5_d60677f4d23647d597a878aa16090dc8~mv2.png' + $fit
  'images/courses/business-statistics.jpg'  = $img + '540fb5_4e3c577be7e14774babb0da0309447eb~mv2.jpg' + $fit
  'images/courses/pricing.jpg'              = $img + '540fb5_ba4e6fbca843480f8fa467d093ac3883~mv2.jpg' + $fit

  # Lecture Notes for Online Teaching (Dec 2023)
  'files/lecture-notes/day-01.pdf' = $base + '12468bc604904164bcda4f3fa7a1cfbf.pdf'
  'files/lecture-notes/day-02.pdf' = $base + 'ff81914b388944c39b24769ec2d203f8.pdf'
  'files/lecture-notes/day-03.pdf' = $base + '0a31eb42c1e24ed48c6cd627fcb42368.pdf'
  'files/lecture-notes/day-04.pdf' = $base + '1c4132e65e2d4c0b8bb84f18785b2914.pdf'
  'files/lecture-notes/day-05.pdf' = $base + '1fc1851763524a909e9d4951cd8c6f47.pdf'
  'files/lecture-notes/day-06.pdf' = $base + '6c53e236990d4d698a03bae9f3626e12.pdf'
  'files/lecture-notes/day-07.pdf' = $base + '1dd7a3d2da15457094f27da5ff3556b0.pdf'
  'files/lecture-notes/day-08.pdf' = $base + '5e22f16de5ed488db09355a9203285f7.pdf'
  'files/lecture-notes/day-09.pdf' = $base + '339d52d495dd4a9b93cfb81ce84004ef.pdf'
  'files/lecture-notes/day-10.pdf' = $base + 'adc8a2863ae341bf8766dcca9affe5b8.pdf'
  'files/lecture-notes/day-11.pdf' = $base + 'f076b75e6a834fdc93d0c0320318567a.pdf'
  'files/lecture-notes/day-12.pdf' = $base + 'e019279b5b1144fd917ce5b226a729cf.pdf'
  'files/lecture-notes/day-13.pdf' = $base + 'c1dd162f96c747308165e6e7e06170c1.pdf'
  'files/lecture-notes/day-14.pdf' = $base + '46fb23f4072d4400add6f921e748ef6a.pdf'
  'files/lecture-notes/day-15.pdf' = $base + '5594313467bf46719912946673391b2c.pdf'
}

$ok = 0; $fail = 0
foreach ($rel in $files.Keys) {
  $dest = Join-Path $root $rel
  if ($OnlyMissing -and (Test-Path $dest)) { continue }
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
