# Lecture Transcriber

Turn a folder of recorded lectures into text with one command, for free and on your own computer.

A friend in first year of law school had hundreds of lecture videos to revise. Listening to everything again and taking notes by hand was taking too long. With this, the text is already there: you only have to read it, highlight it and sum it up.

We used it on almost 500 lectures, about one million words.

## How it works

```mermaid
flowchart LR
    A[Lecture video] -->|ffmpeg| B[audio/*.mp3]
    B -->|Whisper| C[transcripts/*.txt]
    C -->|reading| D[notes/ : revision sheets]
```

1. ffmpeg takes the sound out of the video.
2. `transcribe.ps1` gives each MP3 to Whisper, the speech recognition model made by OpenAI.
3. Each lecture becomes a text file with the same name.
4. The revision sheets are written by hand from the text.

Everything runs on the computer. No recording is sent to a server.

## Install

You need Windows and Python 3.12.

```powershell
winget install Gyan.FFmpeg
```

Open a new terminal, then from the project folder:

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Whisper downloads its model by itself the first time.

## Use it

Take the sound out of a video:

```powershell
ffmpeg -i "C:\path\lecture_01.mp4" -vn -q:a 4 audio\lecture_01.mp3
```

Transcribe everything in the `audio` folder:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\transcribe.ps1
```

| Option | Default | Values |
|---|---|---|
| `-Model` | `small` | `tiny`, `base`, `small`, `medium`, `large` |
| `-Lang` | `fr` | language code (`fr`, `en`, `es`...) |
| `-Format` | `txt` | `txt`, `srt`, `vtt`, `json`, `tsv`, `all` |
| `-Device` | `cpu` | `cpu`, or `cuda` with a CUDA version of PyTorch |

A bigger model makes fewer mistakes but takes longer. `small` is a good balance without a graphics card.

## Good to know

- Whisper gets some names and legal terms wrong, so the text has to be checked.
- Each run starts again from zero. Take the finished MP3 files out of `audio` before the next one.
- This repository only has the code. The recordings and their text belong to the teachers and the university, so they are not here.

## What could be added

- Read the videos directly
- Skip the lectures already done
- Create a Word document with the key terms highlighted
