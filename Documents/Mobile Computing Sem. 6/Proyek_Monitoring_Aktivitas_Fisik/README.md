# APLIKASI MONITORING AKTIVITAS FISIK MAHASISWA

## Proyek Mobile Computing Semester 6

**Judul Lengkap:**
APLIKASI MONITORING AKTIVITAS FISIK MAHASISWA BERBASIS ANDROID MENGGUNAKAN SENSOR ACCELEROMETER DAN STEP COUNTER

---

## 📋 Daftar Isi

1. [Deskripsi Proyek](#deskripsi-proyek)
2. [Fitur Utama](#fitur-utama)
3. [Teknologi yang Digunakan](#teknologi-yang-digunakan)
4. [Requirement](#requirement)
5. [Instalasi](#instalasi)
6. [Struktur Project](#struktur-project)
7. [Dokumentasi](#dokumentasi)
8. [Build & Deployment](#build--deployment)
9. [Hasil Testing](#hasil-testing)
10. [Author](#author)

---

## 📱 Deskripsi Proyek

Aplikasi monitoring aktivitas fisik dirancang untuk membantu mahasiswa memantau aktivitas fisik harian mereka. Aplikasi mengintegrasikan sensor accelerometer dan step counter dari smartphone Android untuk memberikan data real-time tentang:

- Jumlah langkah yang ditempuh
- Jarak tempuh (dalam kilometer)
- Kalori yang terbakar
- Durasi aktivitas
- Pola gerakan (melalui accelerometer)

Aplikasi ini dilengkapi dengan:
- Database lokal untuk penyimpanan data
- Visualisasi data dalam bentuk grafik
- Sistem notifikasi pengingat
- Interface yang user-friendly dan responsif

---

## ✨ Fitur Utama

### 1. **Autentikasi Pengguna**
- Login menggunakan Nama dan NPM
- Registrasi untuk pengguna baru
- Session management dengan SharedPreferences

### 2. **Dashboard Aktivitas**
- Tampilan ringkas aktivitas harian
- Progress indicator untuk pencapaian target
- Statistik harian: langkah, jarak, kalori, durasi

### 3. **Monitoring Real-time**
- Monitor step counter secara real-time
- Deteksi gerakan dengan accelerometer
- Update data setiap detik
- Start/Stop monitoring dengan mudah

### 4. **Perhitungan Aktivitas**
- Perhitungan jarak berdasarkan formula stride (0.75m)
- Perhitungan kalori menggunakan METs method
- Perhitungan durasi aktivitas

### 5. **Penyimpanan Data**
- Database SQLite terintegrasi
- Menyimpan: nama, NPM, tanggal, langkah, jarak, kalori, durasi
- Data tetap tersimpan meski aplikasi ditutup

### 6. **Riwayat Aktivitas**
- Tampilan history aktivitas harian
- Filter berdasarkan tanggal
- Detail aktivitas lengkap per hari

### 7. **Visualisasi Data**
- Grafik aktivitas 7 hari terakhir
- Grafik aktivitas 30 hari terakhir
- Chart tipe: Line Chart, Bar Chart
- Metrik: Langkah, Jarak, Kalori

### 8. **Reset Data Harian**
- Automatic reset setiap tengah malam
- Data sebelumnya tetap tersimpan dalam riwayat
- Notifikasi reset data

### 9. **Notifikasi Pengingat**
- Notifikasi jika tidak bergerak 30 menit
- Pesan motivasi dari sistem
- Dapat dikustomisasi interval

### 10. **Profil Pengguna**
- Edit profil (berat, usia, gender)
- Tampilan statistik keseluruhan
- Manajemen akun

### 11. **Pengaturan**
- Ubah target langkah harian
- Ubah interval notifikasi
- Pilihan tema (Light/Dark)
- Backup & restore data

### 12. **Material Sensor Monitoring**
- Sensor accelerometer (X, Y, Z axis)
- Sensor step counter
- Magnitude calculation
- Data logging untuk analisis

---

## 🛠️ Teknologi yang Digunakan

### Frontend Framework
- **Flutter** 3.10+ - Cross-platform UI framework
- **Dart 3.0+** - Programming language

### State Management
- **Provider 6.1.0** - State management solution

### Database
- **sqflite 2.3.0** - SQLite wrapper
- **path 1.8.3** - Path provider

### Sensor Integration
- **pedometer 3.0.0** - Step counter sensor
- **sensors_plus 2.0.2** - Accelerometer & other sensors

### Data Visualization
- **fl_chart 0.65.0** - Beautiful charts library

### Notifications
- **flutter_local_notifications 17.0.0** - Local notifications

### Storage
- **shared_preferences 2.2.0** - Key-value storage
- **google_fonts 6.0.0** - Google Fonts

### Utilities
- **intl 0.19.0** - Internationalization

### Platform Requirements
- **Android:** 6.0 (API 23) or higher
- **iOS:** 11.0 or higher

---

## ⚙️ Requirement

### Hardware Requirements
- Device Android minimum 6.0 (API 23)
- Sensor accelerometer
- Sensor step counter
- Minimal 100MB storage space
- RAM 2GB minimum (recommended 4GB+)

### Development Environment
```
Flutter: >=3.10.0
Dart: >=3.0.0
Android SDK: >=21
Build tools: 34.0.0
JDK: 11 or higher
```

### Permissions (Android)
```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.ACTIVITY_RECOGNITION" />
<uses-permission android:name="android.permission.BODY_SENSORS" />
```

---

## 📥 Instalasi

### 1. Clone Repository
```bash
git clone https://github.com/[username]/aktivitas-fisik.git
cd aktivitas-fisik/flutter_app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run Application
```bash
flutter run
```

### 4. Build APK
```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release
```

Lihat [Panduan Build & Hosting](dokumentasi/analisis/04_PANDUAN_BUILD_HOSTING.md) untuk detail lengkap.

---

## 📂 Struktur Project

```
aktivitas-fisik/
├── flutter_app/
│   ├── lib/
│   │   ├── main.dart
│   │   ├── database/
│   │   │   └── database_helper.dart
│   │   ├── models/
│   │   │   ├── user_model.dart
│   │   │   └── aktivitas_model.dart
│   │   ├── providers/
│   │   │   ├── auth_provider.dart
│   │   │   └── aktivitas_provider.dart
│   │   ├── screens/
│   │   │   ├── login_screen.dart
│   │   │   ├── dashboard_screen.dart
│   │   │   └── [other screens]
│   │   ├── services/
│   │   │   ├── sensor_service.dart
│   │   │   └── notification_service.dart
│   │   ├── widgets/
│   │   ├── utils/
│   │   └── providers/
│   ├── pubspec.yaml
│   ├── android/
│   └── ios/
├── dokumentasi/
│   ├── analisis/
│   │   ├── 01_ANALISIS_DAN_PERANCANGAN.md
│   │   ├── 02_PENGUJIAN.md
│   │   ├── 03_PANDUAN_IMPLEMENTASI.md
│   │   └── 04_PANDUAN_BUILD_HOSTING.md
│   ├── ui_ux/
│   │   └── DESAIN_UI_UX.md
│   ├── database/
│   │   └── DESAIN_DATABASE.md
│   └── laporan_akademik/
│       ├── LAPORAN_PROYEK.md
│       └── ARTIKEL_ILMIAH.md
└── README.md
```

---

## 📖 Dokumentasi

### Analisis & Perancangan
- [Analisis dan Perancangan](dokumentasi/analisis/01_ANALISIS_DAN_PERANCANGAN.md)
  - Latar belakang, rumusan masalah, tujuan
  - Use case diagram, activity diagram, sequence diagram
  - Class diagram, ERD, flowchart

### Database
- [Desain Database](dokumentasi/database/DESAIN_DATABASE.md)
  - Tabel schema dengan penjelasan lengkap
  - Relasi antar tabel
  - Query penting
  - Backup & recovery strategy

### UI/UX Design
- [Desain UI/UX](dokumentasi/ui_ux/DESAIN_UI_UX.md)
  - Wireframe setiap halaman
  - Penjelasan desain
  - Struktur navigasi
  - Design consistency

### Implementasi
- [Panduan Implementasi](dokumentasi/analisis/03_PANDUAN_IMPLEMENTASI.md)
  - Penjelasan main.dart
  - Database implementation
  - Sensor integration
  - Screen implementation
  - Best practices

### Testing
- [Pengujian](dokumentasi/analisis/02_PENGUJIAN.md)
  - Black box testing (15 test cases)
  - Sensor accuracy testing
  - Performance testing
  - User acceptance testing
  - Test results & analysis

### Build & Deployment
- [Panduan Build & Hosting](dokumentasi/analisis/04_PANDUAN_BUILD_HOSTING.md)
  - Build APK debug & release
  - Generate keystore
  - GitHub Release
  - Firebase App Distribution
  - Troubleshooting

### Laporan Akademik
- [Laporan Proyek](dokumentasi/laporan_akademik/LAPORAN_PROYEK.md)
  - BAB I: Pendahuluan
  - BAB II: Tinjauan Pustaka
  - BAB III: Metodologi
  - BAB IV: Implementasi & Pengujian
  - BAB V: Kesimpulan & Saran

### Artikel Ilmiah
- [Artikel Ilmiah](dokumentasi/laporan_akademik/ARTIKEL_ILMIAH.md)
  - Format jurnal akademik
  - Abstrak & kata kunci
  - Metodologi penelitian
  - Hasil & pembahasan
  - Referensi ilmiah

---

## 🚀 Build & Deployment

### Build APK Debug
```bash
cd flutter_app
flutter build apk --debug
```
Output: `build/app/outputs/apk/debug/app-debug.apk`

### Build APK Release
```bash
flutter build apk --release
```
Output: `build/app/outputs/apk/release/app-release.apk`

### Deploy ke GitHub Release
```bash
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
# Kemudian upload APK via GitHub web interface
```

### Deploy ke Firebase App Distribution
```bash
firebase appdistribution:distribute build/app/outputs/apk/release/app-release.apk \
  --release-notes "v1.0.0: Initial release"
```

Lihat [Panduan lengkap](dokumentasi/analisis/04_PANDUAN_BUILD_HOSTING.md) untuk detail.

---

## ✅ Hasil Testing

### Black Box Testing
| Test Cases | Pass | Fail | Pass Rate |
|-----------|------|------|-----------|
| 15 | 15 | 0 | 100% |

### Sensor Accuracy
| Sensor | Accuracy | Status |
|--------|----------|--------|
| Step Counter | 98.2% | ✓ PASS |
| Accelerometer | ±3.7% variasi | ✓ PASS |
| Data Jarak | 99.1% | ✓ PASS |
| Kalori | 99.7% | ✓ PASS |

### Performance Metrics
| Metrik | Nilai | Status |
|--------|-------|--------|
| Loading Time | 0.8 detik | ✓ PASS |
| Memory Usage | 150MB avg | ✓ PASS |
| Battery Consumption | 6.2% per jam | ✓ PASS |

### User Acceptance Testing
| Aspek | Score |
|-------|-------|
| Ease of Use | 4.6/5.0 |
| Feature Completeness | 4.3/5.0 |
| Visual Design | 4.5/5.0 |
| Overall Satisfaction | 4.5/5.0 |

---

## 🔗 Links

### Repository
- GitHub: [aktivitas-fisik](https://github.com/[username]/aktivitas-fisik)

### Distribution
- Firebase App Distribution: [Link](https://console.firebase.google.com/project/aktivitas-fisik)
- GitHub Release: [Download APK](https://github.com/[username]/aktivitas-fisik/releases)

### Contact
- Email: [email@university.ac.id](mailto:email@university.ac.id)

---

## 👤 Author

**Nama Mahasiswa:** [Nama Lengkap]
**NPM:** [NPM]
**Program Studi:** Informatika / Teknik Informatika
**Universitas:** [Nama Universitas]
**Pembimbing:** [Nama Dosen Pembimbing]

**Tanggal Selesai:** Juni 15, 2024

---

## 📝 License

Proyek ini dibuat untuk keperluan akademik mata kuliah Mobile Computing.

---

## 🙏 Ucapan Terima Kasih

Terima kasih kepada:
- Bapak/Ibu [Nama Dosen] selaku pembimbing proyek
- Flutter community atas library dan dukungan
- Android developer community

---

## ❓ FAQ

**Q: Bisakah aplikasi digunakan di iOS?**
A: Code Flutter dapat dikompilasi untuk iOS, namun dokumentasi ini fokus pada Android.

**Q: Apakah data saya aman?**
A: Data disimpan secara lokal di device Anda. Tidak ada data yang dikirim ke server.

**Q: Bagaimana cara mengatasi step counter yang tidak akurat?**
A: Pastikan Anda berjalan dengan normal dan device tidak dalam kantong terlalu dalam.

**Q: Dapatkah saya menambahkan fitur baru?**
A: Ya! Kode sudah terstruktur dengan baik untuk development selanjutnya.

---

**Last Updated:** Juni 15, 2024
**Version:** 1.0.0
