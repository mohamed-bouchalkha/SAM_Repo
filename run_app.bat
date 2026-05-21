@echo off
REM ───────── Activer l'environnement Conda ─────────
call "C:\ProgramData\Anaconda3\Scripts\activate.bat" sam

REM ───────── Lancer Streamlit via Python ─────────
cd "C:\SAM\SAM-CREOCEAN"
start /B python -m streamlit run "sam_app.py" --server.port 8501 --server.headless true

REM ───────── Attendre que le serveur démarre ─────────
timeout /t 3

REM ───────── Ouvrir le navigateur sur le localhost ─────────
start "" "http://localhost:8501"

pause