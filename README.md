# 🔥 Burn Area Calculator

Aplikasi Flutter untuk menghitung **Total Body Surface Area (TBSA)** pada pasien luka bakar menggunakan **Rule of Nines**. Aplikasi ini membantu tenaga medis dalam menghitung persentase luas luka bakar pada tubuh pasien.

---

## 📱 Fitur Utama

- ✅ Perhitungan luas luka bakar berdasarkan **Rule of Nines**
- ✅ Mendukung perhitungan untuk **Dewasa** dan **Anak-anak**
- ✅ Tampilan diagram tubuh interaktif
- ✅ Hasil perhitungan TBSA yang akurat
- ✅ Informasi klasifikasi tingkat keparahan luka bakar
- ✅ UI/UX yang mudah digunakan

---

## 🖼️ Screenshots

| Home Screen | Body Diagram | Result |
|:-----------:|:------------:|:------:|
| *Pilih usia* | *Pilih area* | *Hasil TBSA* |

---

## 🚀 Cara Menjalankan Aplikasi

### Prasyarat

Pastikan Anda sudah menginstall:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versi 3.10.4 atau lebih baru)
- [Android Studio](https://developer.android.com/studio) atau [VS Code](https://code.visualstudio.com/)
- Emulator Android / iOS Simulator / Device fisik

### Langkah-langkah

1. **Clone repository ini**
   ```bash
   git clone https://github.com/Rissal-10/burn_calculator_app.git
   cd burn_calculator_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Jalankan aplikasi**
   ```bash
   # Untuk mode debug
   flutter run

   # Untuk memilih device tertentu
   flutter run -d <device_id>
   
   # Lihat daftar device yang tersedia
   flutter devices
   ```

4. **Build APK (Android)**
   ```bash
   # Build APK debug
   flutter build apk --debug

   # Build APK release
   flutter build apk --release
   ```
   
   File APK akan tersedia di: `build/app/outputs/flutter-apk/`

---

## 📂 Struktur Project

```
lib/
├── main.dart              # Entry point aplikasi
├── models/
│   ├── body_part.dart     # Model untuk bagian tubuh
│   └── burn_result.dart   # Model untuk hasil perhitungan
├── screens/
│   ├── home_screen.dart           # Halaman utama
│   ├── age_selection_screen.dart  # Pemilihan usia pasien
│   ├── input_burn_area_screen.dart # Input area luka bakar
│   ├── result_screen.dart         # Hasil perhitungan TBSA
│   └── info_screen.dart           # Informasi aplikasi
└── widgets/
    └── body_diagram.dart  # Widget diagram tubuh
```

---

## 📖 Tentang Rule of Nines

**Rule of Nines** adalah metode standar untuk memperkirakan Total Body Surface Area (TBSA) yang terkena luka bakar:

### Dewasa
| Bagian Tubuh | Persentase |
|--------------|:----------:|
| Kepala & Leher | 9% |
| Lengan (masing-masing) | 9% |
| Dada | 9% |
| Perut | 9% |
| Punggung Atas | 9% |
| Punggung Bawah | 9% |
| Kaki (masing-masing) | 18% |
| Perineum | 1% |
| **Total** | **100%** |

### Anak-anak
Persentase berbeda karena proporsi tubuh anak berbeda dengan dewasa (kepala lebih besar proporsinya).

---

## 🛠️ Teknologi

- **Framework:** Flutter 3.10.4+
- **Language:** Dart
- **State Management:** Built-in StatefulWidget
- **Design:** Material Design 3

---

## 👨‍💻 Developer

Dibuat oleh **Rissal**

---

## 📄 Lisensi

Project ini dibuat untuk keperluan edukasi dan kesehatan.
