
 @echo off
 set DOWNLOADS=%USERPROFILE%\Downloads
 set FFMPEG=C:\ffmpeg\bin\ffmpeg.exe

mkdir "%DOWNLOADS%\Converted" 2>nul
 
 for %%f in ("%DOWNLOADS%\*.mp4") do (
    "%FFMPEG%" -i "%%f" "%DOWNLOADS%\%%~nf.mp3"
    if exist "%DOWNLOADS%\%%~nf.mp3" move "%DOWNLOADS%\%%~nf.mp3" "%DOWNLOADS%\Converted\"
 )
 
 echo Done!
 pause
 
