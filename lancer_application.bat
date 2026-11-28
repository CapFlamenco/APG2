@echo off
cd /d "%~dp0"
start "Serveur Registre" cmd /k "python -m uvicorn serveur_registre:app --host 0.0.0.0 --port 8000"
timeout /t 2 /nobreak >nul
start "Simulateur Accueil" python accueil_gendarmerie.py