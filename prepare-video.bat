@echo off
rem ============================================================
rem  Drag a video file onto this file. It creates two small,
rem  fast-starting MP4 files next to the original:
rem     yourvideo-hd.mp4   -> upload as "Upload MP4"
rem     yourvideo-low.mp4  -> upload as "Low-quality version"
rem  Needs ffmpeg:  winget install Gyan.FFmpeg   (then reopen)
rem ============================================================
where ffmpeg >nul 2>nul
if errorlevel 1 (
  echo ffmpeg was not found. Install it first:  winget install Gyan.FFmpeg
  echo Then close this window and drag your video onto this file again.
  pause
  exit /b 1
)
if "%~1"=="" (
  echo Drag a video file onto this file.
  pause
  exit /b 1
)
set "OUT=%~dpn1"
echo Making normal quality...
ffmpeg -y -loglevel error -stats -i "%~1" -vf "scale='min(720,iw)':-2" -c:v libx264 -profile:v main -crf 27 -preset medium -r 30 -pix_fmt yuv420p -c:a aac -b:a 96k -movflags +faststart "%OUT%-hd.mp4"
echo Making low quality (for slow internet)...
ffmpeg -y -loglevel error -stats -i "%~1" -vf "scale='min(360,iw)':-2" -c:v libx264 -profile:v baseline -crf 31 -preset medium -r 24 -pix_fmt yuv420p -c:a aac -b:a 64k -movflags +faststart "%OUT%-low.mp4"
echo.
echo Done:
echo   %OUT%-hd.mp4
echo   %OUT%-low.mp4
pause
