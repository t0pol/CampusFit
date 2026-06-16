# ANALISIS DAN PERANCANGAN SISTEM
## APLIKASI MONITORING AKTIVITAS FISIK MAHASISWA BERBASIS ANDROID

---

## 1. LATAR BELAKANG MASALAH

Gaya hidup sedentari (kurang bergerak) menjadi masalah kesehatan yang signifikan di kalangan mahasiswa modern. Dengan meningkatnya penggunaan teknologi dan aktivitas yang lebih banyak dilakukan di depan layar, mahasiswa cenderung kurang aktif secara fisik. Hal ini dapat menyebabkan berbagai masalah kesehatan seperti obesitas, penyakit jantung, diabetes tipe 2, dan gangguan metabolisme lainnya.

Sensor accelerometer dan step counter yang tersedia di mayoritas smartphone Android dapat dimanfaatkan untuk memantau aktivitas fisik pengguna secara real-time. Dengan memanfaatkan teknologi ini, dapat dibuat sebuah aplikasi yang membantu mahasiswa untuk:

1. Meningkatkan kesadaran terhadap tingkat aktivitas fisik mereka
2. Menetapkan dan mencapai target aktivitas harian
3. Menganalisis pola aktivitas fisik
4. Mendapatkan motivasi untuk menjalani gaya hidup yang lebih aktif

Aplikasi monitoring aktivitas fisik diharapkan dapat menjadi solusi yang praktis, terjangkau, dan mudah digunakan oleh semua kalangan mahasiswa.

---

## 2. RUMUSAN MASALAH

1. Bagaimana merancang dan mengimplementasikan aplikasi monitoring aktivitas fisik yang dapat mengukur jumlah langkah dan gerakan pengguna secara real-time?
2. Bagaimana mengintegrasikan sensor accelerometer dan step counter dari smartphone untuk mendapatkan data aktivitas yang akurat?
3. Bagaimana menyimpan dan mengelola data aktivitas dalam basis data lokal dengan efisien?
4. Bagaimana menampilkan visualisasi data aktivitas dalam bentuk grafik yang mudah dipahami?
5. Bagaimana mengimplementasikan sistem notifikasi untuk mengingatkan pengguna apabila tidak bergerak dalam waktu tertentu?

---

## 3. TUJUAN PENELITIAN

1. Merancang arsitektur sistem aplikasi monitoring aktivitas fisik mahasiswa yang efektif dan efisien
2. Mengimplementasikan fitur sensor accelerometer dan step counter untuk pengukuran aktivitas fisik real-time
3. Mengembangkan sistem database SQLite untuk penyimpanan dan pengelolaan data aktivitas
4. Membuat visualisasi data dalam bentuk grafik aktivitas per hari dan per minggu
5. Mengimplementasikan sistem notifikasi pengingat aktivitas fisik
6. Melakukan pengujian mendalam terhadap aplikasi untuk memastikan kualitas dan keandalan
7. Menghasilkan dokumentasi lengkap dan laporan akademik proyek

---

## 4. MANFAAT PENELITIAN

### Manfaat Teoritis:
1. Menambah pengetahuan tentang implementasi sensor pada perangkat mobile
2. Meningkatkan pemahaman tentang pengembangan aplikasi Android menggunakan Flutter
3. Memberikan wawasan tentang pengelolaan database lokal pada aplikasi mobile

### Manfaat Praktis:
1. Memberikan solusi teknologi untuk monitoring aktivitas fisik
2. Membantu mahasiswa meningkatkan kesadaran terhadap kesehatan fisik mereka
3. Dapat menjadi dasar pengembangan lebih lanjut dengan fitur-fitur yang lebih canggih
4. Memberikan referensi bagi pengembang lain yang ingin membuat aplikasi serupa

---

## 5. ANALISIS KEBUTUHAN SISTEM

### 5.1 Kebutuhan Fungsional

**F1. Autentikasi Pengguna**
- Pengguna dapat melakukan login dengan memasukkan nama dan NPM
- Sistem akan menyimpan data pengguna untuk session berkelanjutan
- Pengguna dapat logout dari sistem

**F2. Dashboard Aktivitas Harian**
- Menampilkan statistik aktivitas harian meliputi: jumlah langkah, jarak tempuh, dan kalori terbakar
- Menampilkan durasi aktivitas dalam jam dan menit
- Menampilkan target aktivitas harian dan persentase pencapaian

**F3. Monitoring Real-time**
- Menampilkan jumlah langkah secara real-time menggunakan step counter
- Menampilkan data gerakan dari accelerometer
- Update data setiap detik atau sesuai dengan frekuensi sensor

**F4. Perhitungan Aktivitas**
- Menghitung jarak tempuh berdasarkan jumlah langkah (dengan panjang stride standar 0.75 meter)
- Menghitung estimasi kalori terbakar berdasarkan: jumlah langkah, berat badan, usia, dan gender
- Menghitung durasi aktivitas

**F5. Penyimpanan Data**
- Semua data aktivitas disimpan ke database SQLite lokal
- Perubahan data status aktivitas dicatat dengan timestamp
- Data tersimpan dengan struktur terorganisir

**F6. Riwayat Aktivitas**
- Menampilkan riwayat aktivitas harian dalam bentuk list
- Menampilkan detail aktivitas untuk tanggal tertentu
- Dapat mengakses data aktivitas dari hari-hari sebelumnya

**F7. Visualisasi Data**
- Menampilkan grafik aktivitas per hari (7 hari terakhir)
- Menampilkan grafik aktivitas per minggu (4 minggu terakhir)
- Grafik menampilkan berbagai metrik: langkah, jarak, dan kalori

**F8. Reset Data Harian**
- Sistem secara otomatis mereset data aktivitas setiap tengah malam
- Data harian sebelumnya tetap tersimpan dalam riwayat
- Notifikasi diberikan saat reset data

**F9. Notifikasi Pengingat**
- Mengirim notifikasi apabila pengguna tidak bergerak selama 30 menit (dapat dikonfigurasi)
- Notifikasi berisi pesan motivasi untuk pengguna
- Pengguna dapat mengatur frekuensi notifikasi

**F10. Manajemen Profil**
- Menampilkan informasi profil pengguna (nama, NPM, berat badan, usia, gender)
- Pengguna dapat mengubah data profil
- Data profil digunakan untuk perhitungan kalori yang lebih akurat

### 5.2 Kebutuhan Non-Fungsional

**NF1. Performa**
- Aplikasi harus responsif dengan loading time < 2 detik
- Sensor harus diupdate setiap detik tanpa lag signifikan
- Penyimpanan database harus efisien dan tidak menggunakan terlalu banyak storage

**NF2. Keamanan**
- Data pengguna disimpan secara lokal dengan aman
- Tidak ada data sensitif yang dikirim ke server eksternal
- Akses data terbatas hanya untuk pengguna yang terautentikasi

**NF3. Kompatibilitas**
- Aplikasi kompatibel dengan Android 6.0 (API Level 23) ke atas
- Kompatibel dengan berbagai ukuran layar smartphone
- Bekerja optimal pada smartphone dengan berbagai spesifikasi hardware

**NF4. Usability**
- Interface yang intuitif dan mudah digunakan
- Navigasi yang jelas dan konsisten
- Warna dan tipografi yang eye-friendly

**NF5. Reliabilitas**
- Data aktivitas tidak hilang meski aplikasi ditutup atau device restart
- Sensor tetap bekerja dalam berbagai kondisi
- Error handling yang baik untuk situasi abnormal

**NF6. Maintainability**
- Kode terstruktur dengan baik dan mudah dipahami
- Dokumentasi lengkap untuk setiap modul
- Mudah untuk menambah fitur baru di masa depan

---

## 6. IDENTIFIKASI AKTOR SISTEM

### Aktor Utama: **Mahasiswa Pengguna Aplikasi**

Karakteristik:
- Mahasiswa perguruan tinggi yang ingin memonitor aktivitas fisik mereka
- Memiliki smartphone Android
- Memiliki pengetahuan dasar penggunaan aplikasi mobile
- Ingin mendapatkan wawasan tentang pola aktivitas fisik mereka

Tugas Utama:
- Login ke aplikasi
- Melihat dashboard aktivitas harian
- Memonitor aktivitas real-time
- Melihat riwayat aktivitas dan grafik
- Mengubah profil pengguna
- Logout dari aplikasi

---

## 7. USE CASE DIAGRAM

```
                              ┌──────────────────────┐
                              │    Mahasiswa         │
                              └──────────────────────┘
                                        │
                    ┌───────────────────┼───────────────────┐
                    │                   │                   │
                    ▼                   ▼                   ▼
              ┌──────────┐        ┌──────────┐      ┌──────────────┐
              │  Login   │        │Lihat Dash│      │Lihat Riwayat │
              └──────────┘        └──────────┘      └──────────────┘
                    │                   │                   │
                    │         ┌─────────┴────────┐          │
                    │         │                  │          │
                    ▼         ▼                  ▼          ▼
        ┌─────────────────┐ ┌─────────────┐ ┌──────────┐ ┌──────────────┐
        │Monitor Real-time│ │Lihat Grafik │ │Ubah Prof│ │Lihat Detail  │
        └─────────────────┘ └─────────────┘ └──────────┘ └──────────────┘
                    │         │                  │          │
                    └─────────┼──────────────────┴──────────┘
                              │
                              ▼
                    ┌─────────────────────┐
                    │ Sistem Aplikasi     │
                    │ Monitoring Aktivitas│
                    └─────────────────────┘

```

---

## 8. ACTIVITY DIAGRAM

### 8.1 Activity Diagram: Use Case Login

```
        ┌─────────┐
        │  Start  │
        └────┬────┘
             │
             ▼
        ┌──────────────────┐
        │ Input Nama & NPM │
        └────┬─────────────┘
             │
             ▼
        ◇──────────────────┐
        │ Data Valid?      │
        └────┬──────────┬──┘
         Ya  │          │ Tidak
             │          └────────┐
             ▼                   ▼
        ┌──────────────┐   ┌──────────────────┐
        │Login Sukses  │   │Tampil Pesan Error│
        └────┬─────────┘   └────┬─────────────┘
             │                  │
             │             ┌────┴──────┐
             │             │  Kembali  │──┐
             │             └───────────┘  │
             │                            │
             │        ┌───────────────────┘
             │        │
             ▼        ▼
        ┌──────────────────┐
        │ Tampil Dashboard │
        └────┬─────────────┘
             │
             ▼
        ┌──────────┐
        │  Finish  │
        └──────────┘
```

### 8.2 Activity Diagram: Monitoring Aktivitas

```
        ┌─────────┐
        │  Start  │
        └────┬────┘
             │
             ▼
        ┌─────────────────────────┐
        │ Aktifkan Sensor         │
        │ - Accelerometer         │
        │ - Step Counter          │
        └────┬────────────────────┘
             │
             ▼
        ┌────────────────────────┐
        │ Baca Data Sensor       │◄─────┐
        │ Update Setiap Detik    │      │
        └────┬───────────────────┘      │
             │                         │
             ▼                         │
        ┌────────────────────────┐     │
        │ Hitung:               │     │
        │ - Langkah             │     │
        │ - Jarak               │     │
        │ - Kalori              │     │
        └────┬───────────────────┘     │
             │                         │
             ▼                         │
        ┌────────────────────────┐     │
        │ Simpan ke Database     │     │
        └────┬───────────────────┘     │
             │                         │
             ▼                         │
        ┌────────────────────────┐     │
        │ Update UI/Dashboard    │     │
        └────┬───────────────────┘     │
             │                         │
             ▼                         │
        ◇──────────────────────┐       │
        │ Pengguna Keluar App? │       │
        └─┬──────────────────┬─┘       │
         Tidak               │ Ya       │
          └──────────────────┼─────────┘
                             │
                             ▼
                        ┌──────────────┐
                        │ Hentikan     │
                        │ Sensor       │
                        └────┬─────────┘
                             │
                             ▼
                        ┌──────────┐
                        │  Finish  │
                        └──────────┘
```

---

## 9. SEQUENCE DIAGRAM

### 9.1 Sequence Diagram: Login

```
Pengguna      UI           Database       Sistem
   │           │              │            │
   │─Input─────│              │            │
   │  Nama&NPM │              │            │
   │           │              │            │
   │           │─Query────────│            │
   │           │  Data User   │            │
   │           │              │            │
   │           │◄─Response────│            │
   │           │              │            │
   │           │──Validasi────┼────────────│
   │           │              │            │
   │           │◄────────────Return────────│
   │           │                           │
   │◄──Sukses──│                           │
   │           │─Save Session─┼────────────│
   │           │              │            │
   │           │─Show────────────────────  │
   │           │  Dashboard               │
   │           │                           │
   │◄──Dashboard UI───────────│            │
```

### 9.2 Sequence Diagram: Simpan Data Aktivitas

```
Sensor      StepCounter    Accelerometer   Database    Dashboard
   │             │              │             │             │
   │─Read Data──►│              │             │             │
   │             │              │             │             │
   │──────────Read Data────────►│             │             │
   │             │              │             │             │
   │◄──Langkah──│              │             │             │
   │             │◄────────────Gerakan───────│             │
   │             │              │             │             │
   │─Hitung─────┼──────────────┼────────────►│             │
   │ Kalori      │              │             │             │
   │             │              │             │             │
   │──────────────────────────────Simpan────►│             │
   │             │              │             │             │
   │◄───────────────────────────Success──────│             │
   │             │              │             │             │
   │             │              │             │◄─Query─────│
   │             │              │             │             │
   │             │              │             │─Return────►│
   │             │              │             │ Data       │
   │             │              │             │             │
   │             │              │             │  Update UI ──→
```

---

## 10. CLASS DIAGRAM

```
┌──────────────────────────┐
│       User               │
├──────────────────────────┤
│ - id: int                │
│ - nama: String           │
│ - npm: String            │
│ - beratBadan: double     │
│ - usia: int              │
│ - gender: String         │
├──────────────────────────┤
│ + login()                │
│ + updateProfile()        │
│ + getProfile()           │
└──────────────────────────┘
          △
          │ uses
          │
┌─────────┴──────────────────┐
│                            │
┌──────────────────────────┐ │ ┌──────────────────────────┐
│   AktivitasFisik         │ │ │    SensorManager         │
├──────────────────────────┤ │ ├──────────────────────────┤
│ - id: int                │ │ │ - accelerometer: Sensor  │
│ - userId: int            │ │ │ - stepCounter: Sensor    │
│ - tanggal: DateTime      │ │ ├──────────────────────────┤
│ - langkah: int           │ │ │ + startMonitoring()      │
│ - jarakTempuh: double    │ │ │ + stopMonitoring()       │
│ - kalori: double         │ │ │ + getStepData()          │
│ - durasiAktivitas: int   │ │ │ + getAccelerometerData() │
├──────────────────────────┤ │ └──────────────────────────┘
│ + hitungJarak()          │ │
│ + hitungKalori()         │ │
│ + hitungDurasi()         │ │
│ + saveToDatabase()       │ │
│ + loadFromDatabase()     │ │
└──────────────────────────┘ │
          △                    │
          │ contains           │
          └────────────────────┘

┌──────────────────────────┐
│   DatabaseHelper         │
├──────────────────────────┤
│ - dbInstance: Database   │
├──────────────────────────┤
│ + createTable()          │
│ + insertAktivitas()      │
│ + updateAktivitas()      │
│ + deleteAktivitas()      │
│ + getAktivitas()         │
│ + getAllAktivitas()      │
└──────────────────────────┘

┌──────────────────────────┐
│  NotificationManager     │
├──────────────────────────┤
│ - notificationId: int    │
│ - channelId: String      │
├──────────────────────────┤
│ + initializeNotification()│
│ + sendReminder()         │
│ + scheduleNotification() │
└──────────────────────────┘
```

---

## 11. ENTITY RELATIONSHIP DIAGRAM (ERD)

```
┌──────────────────────┐
│      User            │
├──────────────────────┤
│ PK| id               │
│   | nama             │
│   | npm              │
│   | beratBadan       │
│   | usia             │
│   | gender           │
│   | createdAt        │
└──────────────────────┘
         │ 1:N
         │
         │ foreignKey: userId
         ▼
┌──────────────────────────┐
│   AktivitasFisik         │
├──────────────────────────┤
│ PK| id                   │
│ FK| userId               │
│   | tanggal              │
│   | langkah              │
│   | jarakTempuh          │
│   | kalori               │
│   | durasiAktivitas      │
│   | createdAt            │
│   | updatedAt            │
└──────────────────────────┘

Relasi:
- Satu User memiliki banyak rekaman AktivitasFisik
- Setiap AktivitasFisik terkait dengan satu User
```

---

## 12. FLOWCHART SISTEM

### 12.1 Main Flowchart

```
            ┌──────────┐
            │  START   │
            └────┬─────┘
                 │
                 ▼
            ┌──────────────┐
            │ Check Login  │
            └┬────────────┬┘
             │ Ya         │ Tidak
             │            └──────┐
             ▼                   │
        ┌────────────┐          ▼
        │Dashboard   │      ┌────────────┐
        └┬──────────┬┘      │Login Screen│
         │          │       └┬──────────┬┘
         │          │        │ Input    │ Cancel
         │          │        │ Success  │ ─→ EXIT
         │          │        │          │
         │          │        └────────┬─┘
         │          │                 │
         │          ▼                 ▼
         │      ┌────────────┐    ┌──────────┐
         │      │Monitor     │    │Dashboard │
         │      │Real-time   │    └────┬─────┘
         │      └┬──────────┬┘         │
         │       │          │         │
         │       ▼          ▼         │
         │   ┌────────┐  ┌───────┐    │
         │   │History │  │Grafik │    │
         │   └────────┘  └───────┘    │
         │       │          │         │
         └───────┴──────────┴─────────┘
                 │
                 ▼
        ┌──────────────────┐
        │ Pilih Menu User  │
        └┬─────────┬──────┬┘
         │         │      │
      Profil   Setting   Logout
         │         │      │
         ▼         ▼      ▼
    ┌───────┐ ┌─────┐  ┌──────────┐
    │Profile│ │Sett │  │Logout &  │
    │Page   │ │     │  │Exit      │
    └───────┘ └─────┘  └────┬─────┘
         │         │         │
         └─────────┴─────────┘
                 │
                 ▼
            ┌────────────┐
            │   END      │
            └────────────┘
```

---

## 13. SUMMARY

Dokumen analisis dan perancangan ini memberikan gambaran lengkap tentang sistem yang akan dibangun. Aplikasi monitoring aktivitas fisik dirancang untuk membantu mahasiswa menjaga kesehatan dengan memanfaatkan sensor smartphone. Sistem telah dianalisis dari berbagai aspek meliputi kebutuhan fungsional, non-fungsional, aktor, diagram use case, activity diagram, sequence diagram, class diagram, dan ERD yang komprehensif.

Dengan desain yang matang ini, implementasi aplikasi dapat dilakukan dengan efisien dan menghasilkan produk yang berkualitas tinggi.
