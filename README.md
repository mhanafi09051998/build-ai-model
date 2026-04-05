# Model AI Sederhana - MNIST Digit Classifier

**Panduan lengkap membuat model AI dari nol di laptop Windows/Linux** dengan TensorFlow/Keras

[Bahasa Indonesia](#bahasa-indonesia) | [English](#english)

---

## 🇮🇩 Bahasa Indonesia

### 📋 Apa Ini?

Repository ini berisi panduan lengkap dan kode untuk membuat **Convolutional Neural Network (CNN)** yang dapat mengenali digit tulisan tangan (0-9) dari dataset MNIST.

**Hasil:** Model dengan akurasi **>98%** dalam ~10 menit (CPU) atau ~2 menit (GPU)

### 🚀 Quick Start

#### Windows:
```bash
# 1. Clone atau download repository ini
# 2. Run installer
setup_windows.bat

# 3. Setelah setup selesai:
venv\Scripts\activate
python src/train.py
```

#### Linux (Ubuntu/Debian):
```bash
# 1. Clone atau download repository ini
# 2. Make installer executable
chmod +x setup_linux.sh
./setup_linux.sh

# 3. Setelah setup selesai:
source venv/bin/activate
python src/train.py
```

### 📁 Struktur Project

```
make model/
├── setup_windows.bat        # Quick installer Windows
├── setup_linux.sh           # Quick installer Linux
├── requirements.txt         # Python dependencies
├── README.md                # Dokumentasi (file ini)
│
├── src/
│   ├── train.py            # Training model
│   ├── evaluate.py         # Evaluasi & metrics
│   └── predict.py          # Prediksi gambar custom
│
├── models/                  # Model tersimpan (.keras)
├── data/                    # Dataset (auto-download)
└── notebooks/              # (Optional) Jupyter notebooks
```

### 📦 Requirements

- **Python**: 3.10 atau 3.11 (disarankan)
- **RAM**: Minimal 4 GB (8 GB lebih baik)
- **OS**: Windows 10/11 atau Linux Ubuntu 20.04+
- **GPU**: Opsional (NVIDIA dengan CUDA untuk accelerasi)

### 🛠️ Instalasi Manual

Jika installer otomatis gagal:

```bash
# 1. Install Python dari python.org (Windows) atau apt (Linux)

# 2. Buat virtual environment
python -m venv venv

# 3. Activate
# Windows: venv\Scripts\activate
# Linux: source venv/bin/activate

# 4. Install dependencies
pip install tensorflow numpy pandas matplotlib scikit-learn

# 5. Jalankan training
python src/train.py
```

### 📖 Dokumentasi Lengkap

Baca file **`PANDUAN_LENGKAP_AI_MODEL.md`** untuk:
- Penjelasan detail tentang setiap komponen
- Troubleshooting masalah umum
- Tips optimasi untuk CPU/GPU
- Sumber belajar lanjutan
- Dataset lain yang bisa dicoba

### 🎯 Contoh Output

Setelah training selesai, Anda akan mendapatkan:

```
============================================================
                    HASIL TRAINING
============================================================

Model: "sequential"
_________________________________________________________________
 Layer (type)                Output Shape              Param #
=================================================================
 conv2d (Conv2D)             (None, 28, 28, 32)        320
 batch_normalization (Batch  (None, 28, 28, 32)        128
 ...
 dense (Dense)               (None, 10)                1290
=================================================================
Total params: 218,730
Trainable params: 218,522
Non-trainable params: 208

Test accuracy: 0.9924 (99.24%)
Test loss: 0.0256

Model saved to: models/mnist_cnn_model.keras
Training plot saved to: models/training_history.png
```

### 🧪 Testing Prediksi

Buat gambar digit (28x28 pixel, hitam/putih) atau pakai gambar dari:

```bash
# Download test images (opsional)
# Contoh: test_digit.png

python src/predict.py test_digit.png
```

Output:
```
Prediction Results:
  Predicted digit: 7
  Confidence: 98.42%

All probabilities:
  0: 0.01%
  1: 0.02%
  2: 0.05%
  ...
  7: 98.42%
  ...
```

### 🔧 Troubleshooting

| Masalah | Solusi |
|---------|--------|
| Python tidak ditemukan | Install Python dari python.org, centang "Add to PATH" |
| pip error | `python -m ensurepip --upgrade` |
| Virtual environment tidak aktif | Run activate script manual: `venv\Scripts\activate` |
| TensorFlow install gagal | Gunakan pip lebih lama: `pip install --upgrade pip==23.2.1` |
| Out of memory (OOM) | Kurangi batch_size di `train.py` menjadi 64 atau 32 |
| GPU tidak terdeteksi | Windows: Gunakan WSL2 atau stick dengan CPU |

### 📚 Belajar Lebih Lanjut

**Framework AI Lain:**
- PyTorch: `pip install torch torchvision`
- scikit-learn: `pip install scikit-learn`

**Dataset untuk Praktek:**
- CIFAR-10 (gambar 10 kelas)
- Fashion-MNIST (pakaian)
- Boston Housing (regresi)
- Iris (klasifikasi sederhana)

**Resources:**
- [TensorFlow Tutorials](https://www.tensorflow.org/tutorials)
- [Keras Documentation](https://keras.io/)
- [Deep Learning Book](https://www.deeplearningbook.org/)

### 🤝 Kontribusi

1. Fork repository ini
2. Buat branch baru: `git checkout -b feature/improvement`
3. Commit perubahan: `git commit -m "Add new feature"`
4. Push ke branch: `git push origin feature/improvement`
5. Buat Pull Request

### 📝 License

MIT License - feel free to use for learning and projects!

---

## 🇺🇸 English

### 📋 What is this?

This repository contains complete guide and code to build a **Convolutional Neural Network (CNN)** that can recognize handwritten digits (0-9) from MNIST dataset.

**Result:** Model with **>98% accuracy** in ~10 minutes (CPU) or ~2 minutes (GPU)

### 🚀 Quick Start

#### Windows:
```bash
# 1. Clone or download this repository
# 2. Run installer
setup_windows.bat

# 3. After setup completes:
venv\Scripts\activate
python src/train.py
```

#### Linux (Ubuntu/Debian):
```bash
# 1. Clone or download this repository
# 2. Make installer executable
chmod +x setup_linux.sh
./setup_linux.sh

# 3. After setup completes:
source venv/bin/activate
python src/train.py
```

### 📁 Project Structure

```
make model/
├── setup_windows.bat        # Windows quick installer
├── setup_linux.sh           # Linux quick installer
├── requirements.txt         # Python dependencies
├── README.md                # This file
│
├── src/
│   ├── train.py            # Model training
│   ├── evaluate.py         # Evaluation & metrics
│   └── predict.py          # Custom image prediction
│
├── models/                  # Saved models (.keras)
├── data/                    # Dataset (auto-downloaded)
└── notebooks/              # (Optional) Jupyter notebooks
```

### 📦 Requirements

- **Python**: 3.10 or 3.11 (recommended)
- **RAM**: Minimum 4 GB (8 GB better)
- **OS**: Windows 10/11 or Linux Ubuntu 20.04+
- **GPU**: Optional (NVIDIA with CUDA for acceleration)

### 🛠️ Manual Installation

If auto-installer fails:

```bash
# 1. Install Python from python.org (Windows) or apt (Linux)

# 2. Create virtual environment
python -m venv venv

# 3. Activate
# Windows: venv\Scripts\activate
# Linux: source venv/bin/activate

# 4. Install dependencies
pip install tensorflow numpy pandas matplotlib scikit-learn

# 5. Run training
python src/train.py
```

### 📖 Full Documentation

Read **`PANDUAN_LENGKAP_AI_MODEL.md`** (in Indonesian) for:
- Detailed explanation of each component
- Troubleshooting common issues
- Optimization tips for CPU/GPU
- Further learning resources
- Other datasets to try

### 🎯 Sample Output

After training completes, you'll see:

```
============================================================
                    TRAINING RESULTS
============================================================

Model: "sequential"
_________________________________________________________________
 Layer (type)                Output Shape              Param #
=================================================================
 conv2d (Conv2D)             (None, 28, 28, 32)        320
 batch_normalization (Batch  (None, 28, 28, 32)        128
 ...
 dense (Dense)               (None, 10)                1290
=================================================================
Total params: 218,730
Trainable params: 218,522
Non-trainable params: 208

Test accuracy: 0.9924 (99.24%)
Test loss: 0.0256

Model saved to: models/mnist_cnn_model.keras
Training plot saved to: models/training_history.png
```

### 🧪 Testing Predictions

Create a digit image (28x28 pixels, black/white) or use test images:

```bash
# Download test images (optional)
# Example: test_digit.png

python src/predict.py test_digit.png
```

Output:
```
Prediction Results:
  Predicted digit: 7
  Confidence: 98.42%

All probabilities:
  0: 0.01%
  1: 0.02%
  2: 0.05%
  ...
  7: 98.42%
  ...
```

### 🔧 Troubleshooting

| Issue | Solution |
|-------|----------|
| Python not found | Install Python from python.org, check "Add to PATH" |
| pip error | `python -m ensurepip --upgrade` |
| Virtual environment not active | Run activate script manually: `venv\Scripts\activate` |
| TensorFlow install fails | Use older pip: `pip install --upgrade pip==23.2.1` |
| Out of memory (OOM) | Reduce batch_size in `train.py` to 64 or 32 |
| GPU not detected | Windows: Use WSL2 or stick with CPU |

### 📚 Learn More

**Other AI Frameworks:**
- PyTorch: `pip install torch torchvision`
- scikit-learn: `pip install scikit-learn`

**Datasets to Try:**
- CIFAR-10 (10 classes images)
- Fashion-MNIST (clothing items)
- Boston Housing (regression)
- Iris (simple classification)

**Resources:**
- [TensorFlow Tutorials](https://www.tensorflow.org/tutorials)
- [Keras Documentation](https://keras.io/)
- [Deep Learning Book](https://www.deeplearningbook.org/)

### 🤝 Contributing

1. Fork this repository
2. Create a new branch: `git checkout -b feature/improvement`
3. Commit changes: `git commit -m "Add new feature"`
4. Push to branch: `git push origin feature/improvement`
5. Open a Pull Request

### 📝 License

MIT License - free to use for learning and projects!

---

## ⭐ Star this Repository

If this guide helped you learn AI/ML, please give this repo a star! ⭐

## 📧 Contact

Questions? Issues? Feel free to open an issue or reach out!

---

**Made with ❤️ for AI/ML beginners**

*No GPU required - Start learning today!*