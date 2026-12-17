# Turn every MP3 of the audio folder into text.
param(
  [string]$Model  = "small",  # tiny, base, small, medium or large
  [string]$Lang   = "fr",
  [string]$Format = "txt",    # txt, srt, vtt, json, tsv or all
  [string]$Device = "cpu"     # cpu or cuda
)

$root   = Split-Path $PSScriptRoot
$audio  = Join-Path $root "audio"
$output = Join-Path $root "transcripts"

$venv = Join-Path $root ".venv\Scripts\Activate.ps1"
if (Test-Path $venv) { . $venv }

if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) {
  Write-Host "ffmpeg is missing. Install it with: winget install Gyan.FFmpeg" -ForegroundColor Yellow
  exit 1
}

Get-ChildItem $audio -Filter *.mp3 | ForEach-Object {
  Write-Host "Transcribing $($_.Name) with the $Model model"
  python -m whisper $_.FullName `
    --model $Model `
    --language $Lang `
    --device $Device `
    --fp16 False `
    --output_format $Format `
    --output_dir $output `
    --verbose False
}
