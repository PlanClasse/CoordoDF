@echo off
chcp 65001 >nul
rem Publie Coordo'DF sur GitHub Pages.
rem coordo-df.html (fichier assemble) est recopie dans index.html juste avant l'envoi.
rem Seuls index.html, README.md, LICENSE et .gitignore partent. Le dossier dev\ et les .json ne sont jamais envoyes.
cd /d "%~dp0"

rem Menage des fichiers de travail laisses par Claude dans dev\
for %%F in ("dev\_patch_*" "dev\_tmp_*") do (
  echo Suppression de dev\%%~nxF
  del /f /q "%%~fF"
)
if exist "dev\_tmp_shots\" rd /s /q "dev\_tmp_shots"
if exist "dev\_to_delete\" rd /s /q "dev\_to_delete"

where git >nul 2>&1 || (echo Git n'est pas installe : https://git-scm.com/download/win & pause & exit /b 1)
if not exist ".git" (echo Ce dossier n'est pas encore un depot GitHub : %CD% & echo Creez-le d'abord avec GitHub Desktop ^(voir README^). & pause & exit /b 1)
if not exist "coordo-df.html" (echo coordo-df.html introuvable dans %CD% & pause & exit /b 1)

git pull --rebase --autostash
copy /y "coordo-df.html" "index.html" >nul || (echo ECHEC de la copie vers index.html. & pause & exit /b 1)
git add index.html README.md LICENSE .gitignore
git diff --cached --quiet || git commit -m "Publication %date% %time:~0,5%"
for /f %%n in ('git rev-list --count @{u}..HEAD') do if "%%n"=="0" (echo Rien de nouveau a publier. & pause & exit /b 0)
git push || (echo ECHEC de l'envoi : verifiez la connexion a GitHub. & pause & exit /b 1)

echo.
echo Publie. Le site se met a jour d'ici 1 a 2 minutes : rechargez l'application DEUX fois.
pause
