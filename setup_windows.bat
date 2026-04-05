@echo off
echo ========================================
echo  Quick Setup - AI Model Sederhana
echo  Windows Installer
echo ========================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python tidak ditemukan!
    echo Silakan install Python 3.10 atau lebih dari:
    echo https://www.python.org/downloads/
    echo PASTIKAN centang "Add Python to PATH"
    pause
    exit /b 1
)

echo [1/6] Python ditemukan: %python% --version
echo.

REM Create virtual environment
echo [2/6] Membuat virtual environment...
if exist "venv" (
    echo Folder venv sudah ada, skip...
) else (
    python -m venv venv
    if errorlevel 1 (
        echo [ERROR] Gagal membuat virtual environment
        pause
        exit /b 1
    )
    echo Virtual environment berhasil dibuat!
)
echo.

REM Activate virtual environment
echo [3/6] Mengaktifkan virtual environment...
call venv\Scripts\activate
if errorlevel 1 (
    echo [ERROR] Gagal mengaktifkan virtual environment
    pause
    exit /b 1
)
echo Virtual environment aktif!
echo.

REM Upgrade pip
echo [4/6] Mengupgrade pip...
python -m pip install --upgrade pip setuptools wheel --quiet
echo Pip upgraded!
echo.

REM Install dependencies
echo [5/6] Menginstall dependencies (TensorFlow, NumPy, dll)...
echo Ini mungkin memakan waktu 5-10 menit tergantung koneksi internet...
pip install tensorflow numpy pandas matplotlib scikit-learn --quiet
if errorlevel 1 (
    echo [ERROR] Gagal install beberapa packages
    echo Mencoba install satu per satu...
    pip install tensorflow
    pip install numpy
    pip install pandas
    pip install matplotlib
    pip install scikit-learn
)
echo Dependencies terinstall!
echo.

REM Create necessary folders
echo [6/6] Membuat folder yang diperlukan...
if not exist "models" mkdir models
if not exist "src" mkdir src
echo Folder siap!
echo.

echo ========================================
echo  SETUP SELESAI!
echo ========================================
echo.
echo Langkah selanjutnya:
echo 1. Salin file train.py, evaluate.py, predict.py ke folder src/
echo 2. Jalankan training dengan:
echo    venv\Scripts\activate
echo    python src/train.py
echo.
echo Atau langsung test dengan:
echo    python src/train.py
echo.
echo Untuk deactivate virtual environment, ketik: deactivate
echo ========================================
pause