#!/bin/bash

echo "========================================"
echo " Quick Setup - AI Model Sederhana"
echo " Linux Installer (Ubuntu/Debian)"
echo "========================================"
echo ""

# Check if Python 3 is installed
if ! command -v python3 &> /dev/null; then
    echo "[ERROR] Python3 tidak ditemukan!"
    echo "Silakan install dengan:"
    echo "  sudo apt update && sudo apt install python3 python3-pip python3-venv"
    read -p "Tekan Enter untuk keluar..."
    exit 1
fi

echo "[1/7] Python3 ditemukan: $(python3 --version)"
echo ""

# Check if venv module exists
if ! python3 -c "import venv" &> /dev/null; then
    echo "[WARNING] Module venv tidak ditemukan, installing..."
    sudo apt update
    sudo apt install -y python3-venv python3-dev
fi

# Create virtual environment
echo "[2/7] Membuat virtual environment..."
if [ -d "venv" ]; then
    echo "Folder venv sudah ada, skip..."
else
    python3 -m venv venv
    if [ $? -ne 0 ]; then
        echo "[ERROR] Gagal membuat virtual environment"
        read -p "Tekan Enter untuk keluar..."
        exit 1
    fi
    echo "Virtual environment berhasil dibuat!"
fi
echo ""

# Activate virtual environment
echo "[3/7] Mengaktifkan virtual environment..."
source venv/bin/activate
if [ $? -ne 0 ]; then
    echo "[ERROR] Gagal mengaktifkan virtual environment"
    read -p "Tekan Enter untuk keluar..."
    exit 1
fi
echo "Virtual environment aktif!"
echo ""

# Upgrade pip
echo "[4/7] Mengupgrade pip..."
python -m pip install --upgrade pip setuptools wheel --quiet
echo "Pip upgraded!"
echo ""

# Install dependencies
echo "[5/7] Menginstall dependencies (TensorFlow, NumPy, dll)..."
echo "Ini mungkin memakan waktu 5-10 menit tergantung koneksi internet..."
pip install tensorflow numpy pandas matplotlib scikit-learn --quiet
if [ $? -ne 0 ]; then
    echo "[ERROR] Gagal install beberapa packages"
    echo "Mencoba install satu per satu..."
    pip install tensorflow
    pip install numpy
    pip install pandas
    pip install matplotlib
    pip install scikit-learn
fi
echo "Dependencies terinstall!"
echo ""

# Create necessary folders
echo "[6/7] Membuat folder yang diperlukan..."
mkdir -p models
mkdir -p src
echo "Folder siap!"
echo ""

# Check for GPU support (optional)
echo "[7/7] Mengecek dukungan GPU (opsional)..."
python -c "import tensorflow as tf; gpus = tf.config.list_physical_devices('GPU'); print(f'GPU tersedia: {len(gpus)} device(s)' if len(gpus) > 0 else 'Tidak terdeteksi GPU (hanya CPU)' )" 2>/dev/null || echo "Tidak dapat mengecek GPU (tensorflow belum terinstall?)"
echo ""

echo "========================================"
echo "  SETUP SELESAI!"
echo "========================================"
echo ""
echo "Langkah selanjutnya:"
echo "1. Salin file train.py, evaluate.py, predict.py ke folder src/"
echo "2. Jalankan training dengan:"
echo "   source venv/bin/activate"
echo "   python src/train.py"
echo ""
echo "Atau langsung test dengan:"
echo "   python src/train.py"
echo ""
echo "Untuk deactivate virtual environment, ketik: deactivate"
echo "========================================"
read -p "Tekan Enter untuk keluar..."