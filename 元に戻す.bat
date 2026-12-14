@echo off
rem 試用データ の中身を「_元に戻す前の試用データ」に移してから、_元に戻す用（試す人は使わない） の3つを写して最初の状態に戻す
cd /d "%~dp0"
set n=1
:next
if exist "_元に戻す前の試用データ\%n%回目" (
  set /a n+=1
  goto next
)
if exist "試用データ\*.*" (
  mkdir "_元に戻す前の試用データ\%n%回目"
  move /Y "試用データ\*.*" "_元に戻す前の試用データ\%n%回目\" >nul
  if errorlevel 1 goto ng
)
copy /Y "_元に戻す用（試す人は使わない）\*.xlsx" "試用データ\" >nul
if errorlevel 1 goto ng
attrib -R "試用データ\*.xlsx"
echo 試用データ を最初の状態に戻しました。前の中身は「_元に戻す前の試用データ\%n%回目」に残しました。
echo 本システムの「⑦ 設定・データ」の「当方データを全消去」も済ませてください。
pause
exit /b 0
:ng
echo 戻せませんでした。Excel などで 試用データ のファイルを開いていないか、読み取り専用になっていないか確かめてください。
pause
exit /b 1
