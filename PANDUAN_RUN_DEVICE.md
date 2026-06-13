# 🚀 Panduan Menjalankan LASKA di Device Android Fisik

## ✅ Setup Awal (Sudah Dikerjakan)

✓ Flutter SDK terinstal di: `D:\flutter-sdk`
✓ Android SDK terinstal
✓ Device Android terdeteksi: **RMX2195** (Realme Android 11)
✓ USB Debugging sudah diaktifkan
✓ Aplikasi LASKA sudah dibuat dengan fitur lengkap

---

## 📱 Langkah-Langkah Running Aplikasi

### **LANGKAH 1: Persiapan Device Android**

1. **Hubungkan HP dengan Kabel USB**
   - Pastikan kabel USB dalam kondisi baik
   - Gunakan mode transfer data (bukan charging only)

2. **Aktifkan Developer Mode di HP** (jika belum)
   - Buka `Settings`
   - Scroll ke `About Phone`
   - Tap `Build Number` 7 kali sampai muncul "You are a developer!"

3. **Aktifkan USB Debugging**
   - Kembali ke Settings
   - Buka `Developer Options`
   - Cari dan aktifkan `USB Debugging`
   - Pilih `Allow` ketika dialog muncul di HP

4. **Verifikasi Device Terdeteksi**
   ```bash
   cd D:\LASKA
   D:\flutter-sdk\bin\flutter.bat devices
   ```
   
   Anda harus melihat output seperti:
   ```
   Found 1 connected device:
   RMX2195 (mobile) • 87aafd37 • android-arm64 • Android 11
   ```

---

### **LANGKAH 2: Menjalankan Aplikasi**

**Metode 1: Dari Terminal (Recommended)**
```bash
# Buka Command Prompt/PowerShell
cd D:\LASKA

# Run aplikasi
D:\flutter-sdk\bin\flutter.bat run -d 87aafd37
```

**Metode 2: Dari VS Code**
1. Buka folder project di VS Code: `File → Open Folder → D:\LASKA`
2. Tekan `Ctrl + Shift + D` (Run and Debug)
3. Pilih `Dart & Flutter` jika diminta
4. Aplikasi akan langsung run di device

**Metode 3: Lebih Cepat (Gunakan Environment Variable)**
```bash
# Set Flutter ke PATH permanently
$env:FLUTTER_HOME = "D:\flutter-sdk"
$env:PATH = "$env:FLUTTER_HOME\bin;$env:PATH"

# Sekarang bisa langsung
cd D:\LASKA
flutter run
```

---

### **LANGKAH 3: Proses Build**

Proses pertama kali akan lambat (5-15 menit):

1. **Download SDK Components** (~2-3 menit)
2. **Gradle Compilation** (~5-10 menit)
3. **APK Build & Install** (~2-3 menit)
4. **Run di Device** (instant)

**Ini NORMAL! Biarkan berjalan.**

---

### **LANGKAH 4: Hasil**

Ketika selesai, Anda akan melihat:
```
Launching lib\main.dart on RMX2195 in debug mode...
✓ Built build/app/outputs/flutter-apk/app-debug.apk
Installing and launching...
```

Dan aplikasi LASKA akan muncul di HP Anda! 🎉

---

## 🔄 Development Workflow (Hot Reload)

Setelah app berjalan pertama kali, development jadi LEBIH CEPAT:

### **Hot Reload** (Ubah UI)
```bash
# Di terminal yang masih running app, tekan: r
r
```
App akan refresh tanpa restart (< 1 detik)

### **Hot Restart** (Ubah state/const)
```bash
# Di terminal, tekan: R
R
```
App akan restart (< 5 detik)

### **Rebuild APK**
```bash
# Tekan: q untuk quit
q
# Jalankan ulang
flutter run
```

---

## 🛠️ Troubleshooting

### **Device Tidak Terdeteksi**
```bash
# Cek device
flutter devices

# Restart ADB
D:\flutter-sdk\bin\flutter.bat doctor -v

# Jika masih tidak muncul:
# 1. Unplug HP
# 2. Restart HP
# 3. Plug ulang kabel USB
# 4. Pilih "Allow" di dialog HP
```

### **Build Error "Cannot find Android SDK"**
```bash
# Set Android SDK Path
$env:ANDROID_HOME = "C:\Android\sdk"  # atau lokasi SDK Anda
flutter config --android-sdk $env:ANDROID_HOME
```

### **APK Gagal Install**
```bash
# Uninstall versi lama
flutter install
# atau manual
adb uninstall com.example.laska
flutter run
```

### **Gradle Build Lambat**
- Ini normal untuk build pertama kali
- Build kedua akan lebih cepat (cache tersimpan)
- Gunakan komputer dengan spek tinggi untuk lebih cepat

---

## 📦 Build Release APK

Setelah testing selesai, buat APK untuk release:

```bash
cd D:\LASKA

# Build APK Release
flutter build apk --release

# APK akan ada di:
# build/app/outputs/flutter-apk/app-release.apk

# Install ke device
adb install build/app/outputs/flutter-apk/app-release.apk
```

---

## 📊 Struktur File Project

```
D:\LASKA\
├── lib\
│   ├── main.dart                    # Entry point
│   ├── screens\
│   │   ├── home_screen.dart         # Home dengan 9 menu grid
│   │   ├── timeline_screen.dart     # Timeline tab
│   │   ├── about_screen.dart        # About tab
│   │   └── detail_screens\          # 9 detail screens
│   └── widgets\
│       └── menu_card.dart           # Custom menu widget
├── android\                         # Native Android code
├── pubspec.yaml                     # Dependencies & config
└── README.md                        # Dokumentasi
```

---

## 🎨 Features Aplikasi

✨ **9 Menu Utama:**
- Gambar Koloni
- Timeline 1905-1941
- Arsip Sosial Geografis  
- Galeri Alat & Peralatan
- Penelitian Pendudukan
- Katalog Museum
- Kasus & PBL
- Tugas Soal
- Tentang Kami

✨ **3 Bottom Navigation Tabs:**
- Home (Menu grid)
- Timeline (Sejarah interaktif)
- Tentang (Info aplikasi)

---

## 💡 Tips & Tricks

1. **Cepat di Develop:**
   - Gunakan Hot Reload (tekan `r`)
   - Jangan sering full rebuild

2. **Debugging:**
   - Lihat logs dengan: `flutter logs`
   - Gunakan DevTools: `devtools`

3. **Performance:**
   - Device dengan RAM ≥ 4GB recommended
   - WiFi 5GHz lebih stabil daripada 2.4GHz

4. **Keep Device Screen On:**
   - Settings → Developer Options → Stay Awake
   - Jadi screen tidak mati saat debugging

---

## 📞 Bantuan Lebih Lanjut

Jika ada masalah:
1. Baca error message dengan seksama
2. Jalankan: `flutter doctor -v`
3. Cek: https://flutter.dev/docs/get-started/troubleshooting
4. Google error message Anda

---

**Status: ✅ Siap untuk di-test!**

Kembali ke terminal dan tunggu build selesai, atau jalankan `flutter run` lagi.
