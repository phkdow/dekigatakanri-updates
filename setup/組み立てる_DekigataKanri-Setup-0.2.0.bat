@echo off
chcp 65001 > nul
cd /d "%~dp0"
echo DekigataKanri-Setup-0.2.0.exe を組み立てています...
for %%F in (DekigataKanri-Setup-0.2.0.exe.part01 DekigataKanri-Setup-0.2.0.exe.part02 DekigataKanri-Setup-0.2.0.exe.part03 DekigataKanri-Setup-0.2.0.exe.part04 DekigataKanri-Setup-0.2.0.exe.part05 DekigataKanri-Setup-0.2.0.exe.part06 DekigataKanri-Setup-0.2.0.exe.part07) do if not exist "%%F" (
  echo 部品 %%F が見つかりません。すべての部品をこのバッチと同じフォルダに置いてください。
  pause
  exit /b 1
)
copy /b DekigataKanri-Setup-0.2.0.exe.part01+DekigataKanri-Setup-0.2.0.exe.part02+DekigataKanri-Setup-0.2.0.exe.part03+DekigataKanri-Setup-0.2.0.exe.part04+DekigataKanri-Setup-0.2.0.exe.part05+DekigataKanri-Setup-0.2.0.exe.part06+DekigataKanri-Setup-0.2.0.exe.part07 "DekigataKanri-Setup-0.2.0.exe" > nul
if errorlevel 1 (
  echo 組み立てに失敗しました。
  pause
  exit /b 1
)
for /f "tokens=* delims=" %%H in ('certutil -hashfile "DekigataKanri-Setup-0.2.0.exe" SHA256 ^| findstr /v ":"') do (
  set "HASH=%%H"
  goto :check
)
:check
set "HASH=%HASH: =%"
if /i "%HASH%"=="4F0CC7C947CD1EF15EFB69D87DE90BD673C35742E020DC6CAABF35287875BF54" (
  echo できました: DekigataKanri-Setup-0.2.0.exe（中身の確認も OK）
  echo 部品のファイル（.part01 など）は削除してかまいません。
) else (
  echo 組み立てたファイルの中身が元と違います。部品をもう一度受け取り直してください。
  del "DekigataKanri-Setup-0.2.0.exe"
  pause
  exit /b 1
)
pause
