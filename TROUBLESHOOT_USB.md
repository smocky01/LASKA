# 🔧 Troubleshooting - Device Android Tidak Terdeteksi

## ❌ Masalah: "Device tidak ditemukan"

Solusi berikut secara berurutan:

---

### **STEP 1: Cek Koneksi Fisik (5 menit)**

1. **Unplug USB Cable** dari HP
2. **Tunggu 10 detik**
3. **Plug ulang USB Cable**
4. **Tunggu 5 detik** - lihat HP untuk notifikasi

Jika di HP muncul dialog:
```
"Allow access to device data?"
"This computer wants to access your device"
```

**Tap: ALLOW** atau **YES**

---

### **STEP 2: Aktifkan USB Debugging (Jika Belum)**

Di HP:
1. Buka **Settings**
2. Scroll ke **Developer Options** (jika tidak ada, lihat STEP 3)
3. Cari **USB Debugging**
4. Tap toggle untuk **ON** (biru/hijau)
5. Jika ada dialog, tap **ALLOW**

---

### **STEP 3: Enable Developer Mode (Jika Belum Ada)**

Di HP:
1. Buka **Settings**
2. Scroll ke **About Phone**
3. Cari **Build Number**
4. **Tap 7 kali** sampai muncul: "You are now a developer!"
5. Kembali ke Settings
6. Sekarang **Developer Options** akan muncul
7. Lakukan STEP 2

---

### **STEP 4: Restart USB Connection**

Di Windows PowerShell (Administrator):

```powershell
# Disconnect
D:\Android\Sdk\platform-tools\adb.exe kill-server

# Wait 5 seconds
Start-Sleep -Seconds 5

# Reconnect
D:\Android\Sdk\platform-tools\adb.exe start-server

# Check devices
D:\Android\Sdk\platform-tools\adb.exe devices -l
```

Anda seharusnya melihat:
```
List of devices attached
RMX2195    device usb:XXX-X.X
```

---

### **STEP 5: Update ADB Drivers (Jika Masih Tidak Terdeteksi)**

**Windows:**
1. Buka **Device Manager**
2. Cari **Android Device** atau **Unknown Device**
3. Right-click → **Update Driver**
4. Pilih **Browse my computer for driver software**
5. Navigate ke: `D:\Android\Sdk\usb_driver`
6. Klik **Next** hingga selesai

---

### **STEP 6: Uninstall & Reinstall USB Driver**

1. Di **Device Manager**, cari device Anda
2. Right-click → **Uninstall device**
3. Centang "Delete the driver software for this device"
4. Klik **Uninstall**
5. **Unplug USB** dari HP
6. **Plug ulang**
7. Windows akan auto-detect & install driver baru

---

### **STEP 7: Check HP USB Mode**

Di HP:
1. Buka **Settings**
2. Cari **USB Options** atau **Connection Type**
3. Pilih **Transfer Files (MTP)** atau **File Transfer**
4. **Jangan pilih "Charging Only"**

---

### **STEP 8: Alternative - Use Windows Device Manager**

Tekan **Win + X** → Pilih **Device Manager**

Cari perangkat dengan tanda:
- 🟡 Warning (Yellow triangle) = Driver issue
- 🔴 Error (Red X) = Major problem

Jika ada:
1. Right-click
2. Update/Uninstall/Reinstall driver

---

## ✅ Verifikasi Koneksi

Jalankan di PowerShell:

```powershell
$env:FLUTTER_HOME = "D:\flutter-sdk"
$env:PATH = "$env:FLUTTER_HOME\bin;$env:PATH"

# Cek devices
flutter devices

# Output yang diharapkan:
# Found X connected devices:
#   RMX2195 (mobile) • 87aafd37 • android-arm64 • Android 11
```

Jika berhasil terdeteksi, lanjut ke build:

```powershell
cd D:\LASKA
flutter run
```

---

## 🆘 Jika Masih Tidak Terdeteksi

Cek berikut:

### **A. Cek Android SDK Path**
```powershell
$env:ANDROID_HOME = "D:\Android\Sdk"
flutter doctor -v
```

### **B. Cek USB Cable**
- Gunakan kabel original atau berkualitas
- Kabel charging saja kemungkinan tidak support data transfer
- Coba kabel lain jika punya

### **C. Restart Komputer**
- Close semua aplikasi
- **Restart PC**
- Plug USB kembali

### **D. Reinstall USB Drivers dari Android SDK**
```powershell
cd D:\Android\Sdk\platform-tools
.\adb.exe kill-server
.\adb.exe start-server
.\adb.exe devices
```

### **E. Cek di HP - Settings Ulang**
1. Settings → Apps → Show system apps
2. Cari "MTP" atau "ADB"
3. Clear cache
4. Restart HP
5. Plug USB ulang

---

## 📋 Checklist Sebelum Build

- [ ] Kabel USB terpasang kuat
- [ ] Dialog "Allow" sudah di-tap di HP
- [ ] USB Debugging ON di HP
- [ ] Developer Options sudah aktif
- [ ] `flutter devices` menunjukkan device
- [ ] HP screen hidup (tidak lock/sleep)
- [ ] No power saving mode atau "Stay Awake" mode ON

---

## 🎯 Setelah Device Terdeteksi

```bash
# Bersihkan build
flutter clean

# Ambil dependencies
flutter pub get

# Run aplikasi
flutter run

# Atau langsung tanpa device ID (otomatis)
flutter run -d android
```

---

**Kalau masih error setelah ini, share error message nya ya!** 📝
