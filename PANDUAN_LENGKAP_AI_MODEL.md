# Panduan Lengkap: Membuat Model AI Sederhana di Windows & Linux

## Daftar Isi
1. [Pendahuluan](#pendahuluan)
2. [Persyaratan Sistem](#persyaratan-sistem)
3. [Instalasi Python & Environment](#instalasi-python--environment)
4. [Framework AI/ML yang Direkomendasikan](#framework-aiml-yang-direkomendasikan)
5. [Panduan Windows](#panduan-windows)
6. [Panduan Linux (Ubuntu/Debian)](#panduan-linux-ubuntudebian)
7. [Contoh Proyek: Klasifikasi Gambar Sederhana](#contoh-proyek-klasifikasi-gambar-sederhana)
8. [Tips & Troubleshooting](#tips--troubleshooting)
9. [Sumber Belajar Lanjut](#sumber-belajar-lanjut)

---

## Pendahuluan

Panduan ini akan mengajak Anda membuat model AI sederhana (deep learning/neural network) dari nol, mulai dari instalasi hingga model pertama yang berjalan. Model yang akan dibuat adalah **klasifikasi digit tulisan tangan (MNIST)** menggunakan TensorFlow/Keras.

**Apa yang akan Anda dapat:**
- Instalasi Python dan environment di Windows/Linux
- Setup framework AI (TensorFlow/PyTorch)
- Membuat, melatih, dan mengevaluasi model neural network
- Memahami workflow machine learning dasar

---

## Persyaratan Sistem

### Minimal Requirements:
| Komponen | Minimal | Recommended |
|----------|---------|-------------|
| RAM | 4 GB | 8 GB+ |
| CPU | Dual-core | Quad-core+ |
| GPU | Tidak wajib | NVIDIA GPU (CUDA support) |
| Storage | 5 GB | 20 GB+ |
| OS | Windows 10/11, Ubuntu 20.04+ | Latest versions |

### Opsional (untuk performa lebih baik):
- **NVIDIA GPU** dengan CUDA (untuk accelerasi GPU)
- **CUDA Toolkit** dan **cuDNN** (jika pakai GPU NVIDIA)

---

## Instalasi Python & Environment

### 1. Install Python (3.10 atau lebih)

#### Windows:
1. Download Python dari [python.org](https://www.python.org/downloads/)
2. Pilih versi 3.10 atau 3.11 (versi terbaru mungkin belum didukung sepenuhnya oleh TensorFlow)
3. **PENTING:** Centang checkbox "Add Python to PATH"
4. Install dengan opsi "Customize installation" → centang semua fitur
5. Verify instalasi:
```bash
python --version
pip --version
```

#### Linux (Ubuntu/Debian):
```bash
# Update package list
sudo apt update

# Install Python 3.10
sudo apt install python3.10 python3.10-venv python3-pip

# Atau install versi terbaru via dead snakes PPA
sudo add-apt-repository ppa:deadsnakes/ppa
sudo apt update
sudo apt install python3.11 python3.11-venv python3.11-dev

# Verify
python3 --version
pip3 --version
```

### 2. Buat Virtual Environment (REKOMENDASI)

Virtual environment memisahkan dependency proyek dari sistem global.

#### Windows:
```bash
# Navigasi ke folder proyek
cd C:\Users\Win10\Downloads\make model

# Buat virtual environment
python -m venv venv

# Activate
# Command Prompt:
venv\Scripts\activate
# PowerShell:
venv\Scripts\Activate.ps1
# Git Bash:
source venv/Scripts/activate
```

#### Linux:
```bash
cd ~/Downloads/make\ model  # atau direktori pilihan Anda
python3 -m venv venv
source venv/bin/activate
```

Setelah activate, prompt akan berubah menampilkan `(venv)` di awal.

### 3. Upgrade pip dan Install Package Manager

```bash
python -m pip install --upgrade pip setuptools wheel
```

---

## Framework AI/ML yang Direkomendasikan

| Framework | Kelebihan | Use Case |
|-----------|-----------|----------|
| **TensorFlow/Keras** | Mudah dipelajari, banyak tutorial, production-ready | Pemula, prototyping, deploy |
| **PyTorch** | Fleksibel, research-oriented, dynamic graph | Research, advanced customization |
| **scikit-learn** | Simple API, algorithms klasik, tidak perlu GPU | Traditional ML (linear regression, SVM, etc) |

**Rekomendasi untuk pemula:** **TensorFlow/Keras** karena API-nya lebih sederhana dan dokumentasinya sangat baik.

---

## Panduan Windows

### Langkah 1: Install TensorFlow

```bash
# Pastikan virtual environment aktif
# Install TensorFlow (versi stabil terbaru)
pip install tensorflow

# Atau install dengan GPU support (butuh NVIDIA GPU + CUDA):
# pip install tensorflow[and-cuda]

# Verify instalasi
python -c "import tensorflow as tf; print('TensorFlow version:', tf.__version__); print('GPU Available:', len(tf.config.list_physical_devices('GPU')) > 0)"
```

**Catatan TensorFlow di Windows:**
- TensorFlow 2.10+ tidak lagi mendukung GPU di Windows secara resmi. Gunakan WSL2 (Windows Subsystem for Linux) untuk GPU support.
- Untuk CPU-only, instalasi di Windows berjalan dengan baik.

### Langkah 2: Install Library Tambahan

```bash
pip install numpy pandas matplotlib jupyterlab scikit-learn
```

### Langkah 3: Setup IDE (Optional tapi disarankan)

**VS Code:**
1. Download dari [code.visualstudio.com](https://code.visualstudio.com/)
2. Install ekstensi:
   - Python (Microsoft)
   - Pylance
   - Jupyter
3. Buka folder proyek di VS Code, pilih interpreter dari virtual environment

**PyCharm:**
1. Download dari [jetbrains.com/pycharm](https://www.jetbrains.com/pycharm/)
2. Pilih "Community Edition" (gratis)
3. Buat project baru dan pilih virtual environment yang sudah dibuat

---

## Panduan Linux (Ubuntu/Debian)

### Langkah 1: Install System Dependencies

```bash
# Install build essentials dan library yang diperlukan
sudo apt update
sudo apt install -y build-essential python3-dev python3-pip \
    libssl-dev libffi-dev zlib1g-dev \
    libjpeg-dev libpng-dev libfreetype6-dev \
    libopenblas-dev libblas-dev liblapack-dev \
    curl wget git
```

### Langkah 2: Install TensorFlow

```bash
# Di dalam virtual environment
pip install tensorflow

# Untuk GPU (NVIDIA):
# 1. Install CUDA Toolkit 11.x (untuk TF 2.10) atau 12.x
# 2. Install cuDNN
# 3. pip install tensorflow[and-cuda]

# Verify
python -c "import tensorflow as tf; print('TF:', tf.__version__); print('GPU:', tf.config.list_physical_devices('GPU'))"
```

### Langkah 3: Install JupyterLab (Optional)

```bash
pip install jupyterlab

# Buat kernel Jupyter untuk environment ini
python -m ipykernel install --user --name=venv --display-name="Python (venv)"

# Jalankan JupyterLab
jupyter lab --no-browser --port=8888

# Akses dari browser: http://localhost:8888
```

---

## Contoh Proyek: Klasifikasi Gambar Sederhana

Kita akan membuat **Convolutional Neural Network (CNN)** untuk mengenali digit tulisan tangan dari dataset MNIST.

### Struktur Folder Proyek

```
make model/
├── venv/                    # Virtual environment (ignore di git)
├── data/                    # Dataset akan didownload otomatis
├── models/                  # Model tersimpan
├── notebooks/               # Jupyter notebooks (optional)
├── src/
│   ├── train.py            # Script training
│   ├── evaluate.py         # Script evaluasi
│   └── predict.py          # Script prediksi
├── requirements.txt         # Daftar dependency
└── README.md
```

### 1. Buat requirements.txt

```bash
# Dengan virtual environment aktif
pip freeze > requirements.txt
```

Setelah instalasi TensorFlow dan library lain, file requirements.txt akan berisi:
```
tensorflow==2.16.1
numpy==1.26.4
pandas==2.2.1
matplotlib==3.8.3
scikit-learn==1.4.1
```

### 2. Script Training: `src/train.py`

```python
"""
MNIST Digit Classifier - Convolutional Neural Network
Dataset: MNIST (60k training images, 10k test images)
"""

import os
import numpy as np
import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import matplotlib.pyplot as plt

# Config
MODEL_DIR = "../models"
os.makedirs(MODEL_DIR, exist_ok=True)

print("=" * 60)
print("MNIST Digit Classifier - CNN Training")
print("=" * 60)

# 1. LOAD DATASET
print("\n[1/5] Loading MNIST dataset...")
(x_train, y_train), (x_test, y_test) = keras.datasets.mnist.load_data()

print(f"Training set shape: {x_train.shape}, Labels: {y_train.shape}")
print(f"Test set shape: {x_test.shape}, Labels: {y_test.shape}")
print(f"Pixel values range: {x_train.min()} - {x_train.max()}")

# 2. PREPROCESSING
print("\n[2/5] Preprocessing data...")

# Normalisasi pixel values ke [0, 1]
x_train = x_train.astype("float32") / 255.0
x_test = x_test.astype("float32") / 255.0

# Reshape untuk CNN: (batch, height, width, channels)
x_train = np.expand_dims(x_train, -1)  # (60000, 28, 28, 1)
x_test = np.expand_dims(x_test, -1)    # (10000, 28, 28, 1)

print(f"After reshape: {x_train.shape}")

# One-hot encode labels
num_classes = 10
y_train = keras.utils.to_categorical(y_train, num_classes)
y_test = keras.utils.to_categorical(y_test, num_classes)

print(f"Labels one-hot encoded: {y_train.shape}")

# 3. BUILD MODEL
print("\n[3/5] Building CNN model...")

model = keras.Sequential([
    # Input layer
    layers.Input(shape=(28, 28, 1)),

    # Convolutional blocks
    layers.Conv2D(32, kernel_size=(3, 3), activation="relu", padding="same"),
    layers.BatchNormalization(),
    layers.Conv2D(32, kernel_size=(3, 3), activation="relu", padding="same"),
    layers.BatchNormalization(),
    layers.MaxPooling2D(pool_size=(2, 2)),
    layers.Dropout(0.25),

    layers.Conv2D(64, kernel_size=(3, 3), activation="relu", padding="same"),
    layers.BatchNormalization(),
    layers.Conv2D(64, kernel_size=(3, 3), activation="relu", padding="same"),
    layers.BatchNormalization(),
    layers.MaxPooling2D(pool_size=(2, 2)),
    layers.Dropout(0.25),

    # Fully connected layers
    layers.Flatten(),
    layers.Dense(128, activation="relu"),
    layers.BatchNormalization(),
    layers.Dropout(0.5),
    layers.Dense(num_classes, activation="softmax")
])

model.summary()

# 4. COMPILE MODEL
print("\n[4/5] Compiling model...")
model.compile(
    optimizer=keras.optimizers.Adam(learning_rate=0.001),
    loss="categorical_crossentropy",
    metrics=["accuracy"]
)

# 5. TRAIN MODEL
print("\n[5/5] Training model...")
print("This may take a few minutes on CPU, ~1-2 minutes on GPU")

batch_size = 128
epochs = 10

history = model.fit(
    x_train, y_train,
    batch_size=batch_size,
    epochs=epochs,
    validation_split=0.1,  # 10% dari training untuk validation
    verbose=1
)

# 6. EVALUATE
print("\n" + "=" * 60)
print("EVALUATING MODEL")
print("=" * 60)

test_loss, test_acc = model.evaluate(x_test, y_test, verbose=0)
print(f"\nTest accuracy: {test_acc:.4f}")
print(f"Test loss: {test_loss:.4f}")

# 7. SAVE MODEL
model_path = os.path.join(MODEL_DIR, "mnist_cnn_model.keras")
model.save(model_path)
print(f"\nModel saved to: {model_path}")

# 8. PLOT TRAINING HISTORY
plt.figure(figsize=(12, 4))

plt.subplot(1, 2, 1)
plt.plot(history.history['accuracy'], label='Train Accuracy')
plt.plot(history.history['val_accuracy'], label='Val Accuracy')
plt.title('Model Accuracy')
plt.xlabel('Epoch')
plt.ylabel('Accuracy')
plt.legend()
plt.grid(True)

plt.subplot(1, 2, 2)
plt.plot(history.history['loss'], label='Train Loss')
plt.plot(history.history['val_loss'], label='Val Loss')
plt.title('Model Loss')
plt.xlabel('Epoch')
plt.ylabel('Loss')
plt.legend()
plt.grid(True)

plt.tight_layout()
plot_path = os.path.join(MODEL_DIR, "training_history.png")
plt.savefig(plot_path, dpi=150, bbox_inches='tight')
print(f"Training plot saved to: {plot_path}")

plt.show()

print("\n" + "=" * 60)
print("TRAINING COMPLETE!")
print("=" * 60)
```

### 3. Script Evaluasi: `src/evaluate.py`

```python
"""Evaluasi model MNIST dengan confusion matrix dan sample predictions"""

import numpy as np
import tensorflow as tf
import matplotlib.pyplot as plt
from sklearn.metrics import confusion_matrix, classification_report
import seaborn as sns
import os

MODEL_DIR = "../models"
model_path = os.path.join(MODEL_DIR, "mnist_cnn_model.keras")

print("Loading model...")
model = tf.keras.models.load_model(model_path)

# Load data
(_, _), (x_test, y_test) = tf.keras.datasets.mnist.load_data()
x_test = x_test.astype("float32") / 255.0
x_test = np.expand_dims(x_test, -1)

# Predictions
y_pred_probs = model.predict(x_test, verbose=0)
y_pred = np.argmax(y_pred_probs, axis=1)

# Metrics
print("\nClassification Report:")
print(classification_report(y_test, y_pred, digits=4))

# Confusion Matrix
cm = confusion_matrix(y_test, y_pred)

plt.figure(figsize=(10, 8))
sns.heatmap(cm, annot=True, fmt='d', cmap='Blues', square=True)
plt.title('Confusion Matrix - MNIST Classification')
plt.ylabel('True Label')
plt.xlabel('Predicted Label')
plt.tight_layout()
plt.savefig(os.path.join(MODEL_DIR, "confusion_matrix.png"), dpi=150, bbox_inches='tight')
plt.show()

# Show some predictions
print("\nSample Predictions:")
fig, axes = plt.subplots(2, 5, figsize=(12, 6))
axes = axes.ravel()

for i in range(10):
    axes[i].imshow(x_test[i].squeeze(), cmap='gray')
    axes[i].set_title(f"True: {y_test[i]}, Pred: {y_pred[i]}")
    axes[i].axis('off')

plt.tight_layout()
plt.savefig(os.path.join(MODEL_DIR, "sample_predictions.png"), dpi=150, bbox_inches='tight')
plt.show()
```

### 4. Script Prediksi: `src/predict.py`

```python
"""Prediksi digit tulisan tangan dari file gambar"""

import numpy as np
import tensorflow as tf
import cv2
import sys
import os

MODEL_DIR = "../models"
model_path = os.path.join(MODEL_DIR, "mnist_cnn_model.keras")

def preprocess_image(image_path):
    """Load dan preprocess gambar untuk prediksi"""
    # Read image
    img = cv2.imread(image_path, cv2.IMREAD_GRAYSCALE)
    if img is None:
        raise ValueError(f"Tidak bisa membaca gambar: {image_path}")

    # Resize ke 28x28 (ukuran MNIST)
    img = cv2.resize(img, (28, 28))

    # Invert warna jika perlu (MNIST: digit putih di background hitam)
    # Hitung rata-rata pixel
    if img.mean() > 128:
        img = 255 - img  # Invert

    # Normalisasi
    img = img.astype("float32") / 255.0

    # Reshape untuk model
    img = np.expand_dims(img, -1)  # (28, 28, 1)
    img = np.expand_dims(img, 0)   # (1, 28, 28, 1)

    return img

def predict(image_path):
    """Prediksi digit dari gambar"""
    # Load model
    model = tf.keras.models.load_model(model_path)

    # Preprocess
    img = preprocess_image(image_path)

    # Predict
    predictions = model.predict(img, verbose=0)
    predicted_digit = np.argmax(predictions[0])
    confidence = np.max(predictions[0])

    print(f"\nPrediction Results:")
    print(f"  Predicted digit: {predicted_digit}")
    print(f"  Confidence: {confidence:.2%}")
    print(f"\nAll probabilities:")
    for digit, prob in enumerate(predictions[0]):
        print(f"  {digit}: {prob:.2%}")

    return predicted_digit, confidence

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python predict.py <path_to_image>")
        print("Example: python predict.py test_digit.png")
        sys.exit(1)

    image_path = sys.argv[1]
    if not os.path.exists(image_path):
        print(f"Error: File tidak ditemukan: {image_path}")
        sys.exit(1)

    try:
        predict(image_path)
    except Exception as e:
        print(f"Error: {e}")
        sys.exit(1)
```

### 5. Cara Menjalankan Proyek

```bash
# 1. Pastikan virtual environment aktif
# Windows:
venv\Scripts\activate
# Linux:
source venv/bin/activate

# 2. Install dependencies
pip install -r requirements.txt

# 3. Buat folder models
mkdir models

# 4. Run training
python src/train.py

# 5. Lihat hasil evaluasi
python src/evaluate.py

# 6. Test prediksi dengan gambar sendiri
# Gambar harus:
#   - Format: PNG/JPG
#   - Background: hitam, digit: putih (atau sebaliknya, auto-detect)
#   - Digit di tengah
python src/predict.py path/to/your/image.png
```

---

## Tips & Troubleshooting

### Common Issues di Windows:

**1. "Python not found" atau "pip not recognized"**
```bash
# Restart Command Prompt setelah install Python
# Atau tambah manually ke PATH:
# C:\Users\<username>\AppData\Local\Programs\Python\Python310\
# C:\Users\<username>\AppData\Local\Programs\Python\Python310\Scripts\
```

**2. Error saat install TensorFlow: "Microsoft Visual C++ Redistributable"**
- Download dan install [VC++ Redistributable 2015-2022](https://aka.ms/vs/17/release/vc_redist.x64.exe)

**3. GPU tidak terdeteksi di Windows**
- TensorFlow tidak lagi support GPU di Windows secara native
- Gunakan **WSL2** (Windows Subsystem for Linux) dengan Ubuntu
- Atau gunakan CPU saja (masih cukup untuk belajar)

### Common Issues di Linux:

**1. Permission error saat install package**
```bash
# Jangan gunakan sudo dengan pip di virtual environment
# Jika ada error, coba:
pip install --user <package>
```

**2. "No module named 'tensorflow' after install"**
```bash
# Pastikan virtual environment aktif
which python  # harus mengarah ke folder venv
deactivate     # keluar jika sudah di venv
source venv/bin/activate  # activate ulang
```

**3. Out of memory (OOM)**
- Kurangi `batch_size` di script training (misal: 64 atau 32)
- Tutup aplikasi lain yang makan RAM
- Swap memory bisa membantu tapi akan lebih lambat

### Optimisasi Performa:

**Untuk CPU:**
- Set NUM_THREADS untuk OpenMP:
```bash
export OMP_NUM_THREADS=4  # sesuai jumlah core CPU
```

**Untuk GPU (Linux + NVIDIA):**
- Install CUDA dan cuDNN
- Verifikasi TensorFlow seeing GPU:
```python
python -c "import tensorflow as tf; print(tf.config.list_physical_devices('GPU'))"
```

---

## Sumber Belajar Lanjut

### Dokumentasi Resmi:
- [TensorFlow Tutorials](https://www.tensorflow.org/tutorials)
- [Keras Documentation](https://keras.io/)
- [PyTorch Tutorials](https://pytorch.org/tutorials/)

### Dataset untuk Praktik:
- [MNIST](http://yann.lecun.com/exdb/mnist/) - Digit tulisan tangan
- [CIFAR-10/100](https://www.cs.toronto.edu/~kriz/cifar.html) - Gambar kecil
- [Kaggle Datasets](https://www.kaggle.com/datasets) - Berbagai dataset
- [UCI Machine Learning Repository](https://archive.ics.uci.edu/ml/index.php)

### Kursus Online Gratis:
- [Deep Learning Specialization - Andrew Ng (Coursera)](https://www.coursera.org/specializations/deep-learning)
- [fast.ai](https://course.fast.ai/) - Practical Deep Learning
- [Google Machine Learning Crash Course](https://developers.google.com/machine-learning/crash-course)

### YouTube Channels:
- freeCodeCamp.org
- Sentdex
- 3Blue1Brown (Neural Networks series)
- Yannic Kilcher

### Komunitas:
- [r/learnmachinelearning](https://www.reddit.com/r/learnmachinelearning/)
- [Stack Overflow - TensorFlow tag](https://stackoverflow.com/questions/tagged/tensorflow)
- [Kaggle](https://www.kaggle.com/) - Kompetisi dan notebook

---

## Checklist Success

Setelah menyelesaikan panduan ini, Anda bisa:
- ✅ Install Python dan virtual environment di Windows/Linux
- ✅ Install TensorFlow/Keras
- ✅ Clone/download project template
- ✅ Train model MNIST dengan akurasi > 98%
- ✅ Load dan evaluate model
- ✅ Buat prediksi dengan gambar baru
- ✅ Troubleshooting masalah umum

---

## Next Steps

1. **Experiment dengan arsitektur model** -ubah jumlah layer, filter, atau tambah data augmentation
2. **Coba dataset lain** - CIFAR-10, Fashion-MNIST
3. **Pelajari Transfer Learning** - Gunakan model pre-trained seperti MobileNet, ResNet
4. **Deploy model** - Convert ke TFLite (mobile), TensorFlow.js (web), atau ONNX
5. **Gabungkan dengan Flask/FastAPI** - buat API endpoint
6. **Iklin kompetisi di Kaggle** - terrain untuk skill AI Anda

---

## Kesimpulan

Membuat model AI sederhana tidak memerlukan hardware mahal. Laptop biasa dengan RAM 8GB sudah cukup untuk memulai. Kunci utamanya:

1. **Mulai dari yang sederhana** - MNIST adalah "Hello World" deep learning
2. **Gunakan virtual environment** - Hindari konflik dependency
3. **Pelajari konsep dasar** - Backpropagation, CNN, optimizers
4. **Praktik, praktik, praktik** - Ubah kode, eksperimen, error itu normal
5. **Bergabung dengan komunitas** - Tanya, share, belajar dari orang lain

Selamat belajar dan happy coding! 🚀

---

**Versi:** 1.0 | **Tanggal:** April 2025 | **Untuk:** Pemula AI/ML