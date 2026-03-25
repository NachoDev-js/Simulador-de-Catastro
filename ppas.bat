@echo off
SET THEFILE=C:\Users\TEX\Documents\ing sistemas materias\Algoritmo\trabajo_final_algoritmo\project1.exe
echo Linking %THEFILE%
C:\lazarus\fpc\3.2.2\bin\x86_64-win64\ld.exe -b pei-x86-64  --gc-sections    --entry=_mainCRTStartup    -o "C:\Users\TEX\Documents\ing sistemas materias\Algoritmo\trabajo_final_algoritmo\project1.exe" "C:\Users\TEX\Documents\ing sistemas materias\Algoritmo\trabajo_final_algoritmo\link5324.res"
if errorlevel 1 goto linkend
goto end
:asmend
echo An error occurred while assembling %THEFILE%
goto end
:linkend
echo An error occurred while linking %THEFILE%
:end
