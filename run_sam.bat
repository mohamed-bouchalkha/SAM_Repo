@echo off

REM Vérifier que les paramètres sont fournis
if "%1"=="" (
    echo Usage: run_sam.bat config_path input_path output_path
    exit /b 1
)
if "%2"=="" (
    echo Usage: run_sam.bat config_path input_path output_path
    exit /b 1
)
if "%3"=="" (
    echo Usage: run_sam.bat config_path input_path output_path
    exit /b 1
)

REM Afficher les paramètres pour vérification
echo Config: %1
echo Input: %2
echo Output: %3

REM Activer l'environnement virtuel
call C:\ProgramData\anaconda3\Scripts\activate.bat sam

REM Définir la variable d'environnement pour éviter les conflits OpenMP
set KMP_DUPLICATE_LIB_OK=TRUE

REM Exécuter le script Python avec les paramètres fournis
python C:\SAM\SAM-CREOCEAN\sam.py --config %1 --input %2 --output %3

REM Désactiver l'environnement virtuel
conda deactivate