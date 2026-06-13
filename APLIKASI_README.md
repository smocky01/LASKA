# LASKA - Lampung Masa Koloni

Aplikasi pembelajaran sejarah interaktif tentang Lampung pada era kolonial (1905-1941).

## Fitur Utama

- 🏛️ **Gambar Koloni** - Koleksi foto historis era kolonial
- 📅 **Timeline Interaktif** - Perkembangan sejarah 1905-1941
- 📚 **Arsip Sosial Geografis** - Data dan informasi lengkap
- 🎨 **Galeri Alat & Peralatan** - Koleksi alat tradisional Lampung
- 🔍 **Penelitian Pendudukan** - Studi mendalam tentang pendudukan
- 🏛️ **Katalog Museum** - Koleksi museum dengan benda cagar budaya
- 📖 **Kasus & PBL** - Pembelajaran berbasis masalah
- ✏️ **Tugas Soal** - Evaluasi pembelajaran dengan soal-soal
- ℹ️ **Tentang Kami** - Informasi tentang aplikasi

## Struktur Proyek

```
lib/
├── main.dart                          # Entry point aplikasi
├── screens/
│   ├── home_screen.dart              # Home screen dengan grid menu 3x3
│   ├── timeline_screen.dart          # Timeline untuk tab navigasi
│   ├── about_screen.dart             # About untuk tab navigasi
│   └── detail_screens/
│       ├── gambar_koloni_screen.dart
│       ├── timeline_detail_screen.dart
│       ├── arsip_screen.dart
│       ├── galeri_screen.dart
│       ├── penelitian_screen.dart
│       ├── museum_screen.dart
│       ├── kasus_pbl_screen.dart
│       ├── tugas_soal_screen.dart
│       └── tentang_kami_screen.dart
└── widgets/
    └── menu_card.dart               # Custom widget untuk menu card
```

## Cara Menjalankan

### Prasyarat
- Flutter SDK terbaru
- Android SDK / iOS SDK (sesuai platform target)
- VS Code dengan Flutter extension

### Langkah-langkah

1. **Buka terminal di folder proyek:**
   ```bash
   cd d:\LASKA
   ```

2. **Ambil dependencies:**
   ```bash
   flutter pub get
   ```

3. **Jalankan aplikasi:**
   ```bash
   flutter run
   ```

   Atau untuk platform spesifik:
   ```bash
   flutter run -d android    # Untuk Android
   flutter run -d ios        # Untuk iOS (di macOS)
   ```

4. **Untuk development dengan hot reload:**
   - Buka project di VS Code
   - Tekan `F5` atau gunakan `flutter run`
   - Simpan file untuk hot reload otomatis

## Desain & UI

- **Tema Warna:** Palet warna coklat/tan (#B8956A) untuk mencerminkan tema historis
- **Font:** Poppins (Material Design)
- **Layout:** Responsive dengan Grid 3x3 untuk menu utama
- **Navigation:** Bottom Tab Navigation dengan 3 tab (Home, Timeline, Tentang)

## Fitur Detail

### Home Screen
- Header dengan judul "HALONI (1921)"
- Card utama menampilkan periode sejarah
- Grid 3x3 dengan 9 menu utama
- Setiap menu dapat di-tap untuk melihat detail

### Setiap Detail Screen
- AppBar dengan judul
- Konten spesifik sesuai kategori
- Dialog/popup untuk informasi detail
- Back button otomatis

### Navigation
- Bottom Navigation Bar dengan 3 tab
- Tab Home menampilkan menu utama
- Tab Timeline menampilkan timeline interaktif
- Tab Tentang menampilkan info aplikasi dan tim

## Teknologi yang Digunakan

- **Framework:** Flutter
- **Language:** Dart
- **Design Pattern:** Material Design 3
- **State Management:** StatefulWidget (sederhana)
- **Navigation:** Named Routes & Stack Navigation

## Customization

Untuk menambah konten:

1. **Tambah gambar:**
   - Buat folder `assets/images/`
   - Update `pubspec.yaml`

2. **Ubah tema warna:**
   - Buka `lib/main.dart`
   - Ubah `seedColor` di `ColorScheme.fromSeed()`

3. **Tambah menu baru:**
   - Buat file screen baru di `lib/screens/detail_screens/`
   - Tambahkan MenuCard di `home_screen.dart`

## Testing

Untuk menjalankan tests:
```bash
flutter test
```

## Build Release

Untuk membuat release build:

**Android:**
```bash
flutter build apk        # Build APK
flutter build appbundle  # Build App Bundle untuk Play Store
```

**iOS:**
```bash
flutter build ios
```

## Troubleshooting

1. **Flutter command not found**
   - Tambahkan Flutter bin ke PATH
   - Atau gunakan full path ke flutter executable

2. **Dependencies error**
   ```bash
   flutter clean
   flutter pub get
   ```

3. **Build error**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

## Lisensi

© 2024 LASKA - Lampung Masa Koloni. Semua Hak Dilindungi.

## Kontribusi

Untuk berkontribusi, silakan hubungi tim pengembang melalui:
- Email: info@laska.edu
- Website: www.laska.edu
- Media Sosial: @LaskaLampung

---

**Versi:** 1.0.0  
**Status:** Siap untuk Development & Testing
