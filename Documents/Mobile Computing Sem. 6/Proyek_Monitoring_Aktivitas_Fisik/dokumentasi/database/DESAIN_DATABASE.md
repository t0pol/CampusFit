# DESAIN DATABASE SQLITE
## Aplikasi Monitoring Aktivitas Fisik Mahasiswa

---

## 1. OVERVIEW DATABASE

Database SQLite digunakan untuk menyimpan data aplikasi secara lokal pada perangkat Android. Struktur database dirancang untuk menyimpan informasi pengguna, riwayat aktivitas fisik, dan data terkait lainnya.

**Nama Database:** `aktivitas_fisik.db`

---

## 2. DESAIN TABEL

### 2.1 Tabel: `users`

**Deskripsi:** Menyimpan informasi data pengguna yang login

| No | Nama Atribut | Tipe Data | Constraint | Keterangan |
|----|--------------|-----------|-----------:|-----------|
| 1 | id | INTEGER | PK, NOT NULL, AUTOINCREMENT | ID unik pengguna |
| 2 | nama | TEXT | NOT NULL | Nama lengkap pengguna |
| 3 | npm | TEXT | NOT NULL, UNIQUE | Nomor Pokok Mahasiswa |
| 4 | beratBadan | REAL | NOT NULL | Berat badan dalam kg |
| 5 | usia | INTEGER | NOT NULL | Usia dalam tahun |
| 6 | gender | TEXT | NOT NULL | Jenis kelamin (M/F) |
| 7 | createdAt | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Waktu pembuatan akun |
| 8 | updatedAt | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Waktu update terakhir |

**SQL CREATE:**
```sql
CREATE TABLE users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nama TEXT NOT NULL,
  npm TEXT NOT NULL UNIQUE,
  beratBadan REAL NOT NULL,
  usia INTEGER NOT NULL,
  gender TEXT NOT NULL,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

---

### 2.2 Tabel: `aktivitas_fisik`

**Deskripsi:** Menyimpan data aktivitas fisik harian pengguna

| No | Nama Atribut | Tipe Data | Constraint | Keterangan |
|----|--------------|-----------|-----------:|-----------|
| 1 | id | INTEGER | PK, NOT NULL, AUTOINCREMENT | ID unik aktivitas |
| 2 | userId | INTEGER | FK, NOT NULL | Referensi ke tabel users |
| 3 | tanggal | DATE | NOT NULL | Tanggal aktivitas (YYYY-MM-DD) |
| 4 | langkah | INTEGER | NOT NULL, DEFAULT 0 | Jumlah langkah |
| 5 | jarakTempuh | REAL | NOT NULL, DEFAULT 0.0 | Jarak tempuh dalam meter |
| 6 | kalori | REAL | NOT NULL, DEFAULT 0.0 | Kalori terbakar dalam kkal |
| 7 | durasiAktivitas | INTEGER | NOT NULL, DEFAULT 0 | Durasi aktivitas dalam menit |
| 8 | akselerasi | REAL | DEFAULT 0.0 | Nilai akselerasi rata-rata |
| 9 | createdAt | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Waktu pembuatan record |
| 10 | updatedAt | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Waktu update terakhir |

**SQL CREATE:**
```sql
CREATE TABLE aktivitas_fisik (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  userId INTEGER NOT NULL,
  tanggal DATE NOT NULL,
  langkah INTEGER NOT NULL DEFAULT 0,
  jarakTempuh REAL NOT NULL DEFAULT 0.0,
  kalori REAL NOT NULL DEFAULT 0.0,
  durasiAktivitas INTEGER NOT NULL DEFAULT 0,
  akselerasi REAL DEFAULT 0.0,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX idx_aktivitas_userId_tanggal 
ON aktivitas_fisik(userId, tanggal);
```

---

### 2.3 Tabel: `sensor_logs`

**Deskripsi:** Menyimpan log detail sensor (accelerometer dan step counter) untuk keperluan debugging dan analisis

| No | Nama Atribut | Tipe Data | Constraint | Keterangan |
|----|--------------|-----------|-----------:|-----------|
| 1 | id | INTEGER | PK, NOT NULL, AUTOINCREMENT | ID unik log |
| 2 | userId | INTEGER | FK, NOT NULL | Referensi ke tabel users |
| 3 | tipeData | TEXT | NOT NULL | Tipe data (STEP_COUNTER/ACCELEROMETER) |
| 4 | nilaiX | REAL | DEFAULT NULL | Nilai X accelerometer |
| 5 | nilaiY | REAL | DEFAULT NULL | Nilai Y accelerometer |
| 6 | nilaiZ | REAL | DEFAULT NULL | Nilai Z accelerometer |
| 7 | magnitude | REAL | DEFAULT NULL | Magnitude akselerasi |
| 8 | langkah | INTEGER | DEFAULT NULL | Jumlah langkah terdeteksi |
| 9 | timestamp | DATETIME | NOT NULL | Waktu pencatatan data |

**SQL CREATE:**
```sql
CREATE TABLE sensor_logs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  userId INTEGER NOT NULL,
  tipeData TEXT NOT NULL,
  nilaiX REAL DEFAULT NULL,
  nilaiY REAL DEFAULT NULL,
  nilaiZ REAL DEFAULT NULL,
  magnitude REAL DEFAULT NULL,
  langkah INTEGER DEFAULT NULL,
  timestamp DATETIME NOT NULL,
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX idx_sensor_logs_userId_timestamp 
ON sensor_logs(userId, timestamp);
```

---

### 2.4 Tabel: `notifikasi`

**Deskripsi:** Menyimpan record notifikasi yang telah dikirim kepada pengguna

| No | Nama Atribut | Tipe Data | Constraint | Keterangan |
|----|--------------|-----------|-----------:|-----------|
| 1 | id | INTEGER | PK, NOT NULL, AUTOINCREMENT | ID unik notifikasi |
| 2 | userId | INTEGER | FK, NOT NULL | Referensi ke tabel users |
| 3 | tipe | TEXT | NOT NULL | Tipe notifikasi (REMINDER/ACHIEVEMENT) |
| 4 | judul | TEXT | NOT NULL | Judul notifikasi |
| 5 | pesan | TEXT | NOT NULL | Isi pesan notifikasi |
| 6 | terbaca | BOOLEAN | DEFAULT 0 | Status notifikasi (0=belum, 1=sudah) |
| 7 | createdAt | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Waktu notifikasi dikirim |

**SQL CREATE:**
```sql
CREATE TABLE notifikasi (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  userId INTEGER NOT NULL,
  tipe TEXT NOT NULL,
  judul TEXT NOT NULL,
  pesan TEXT NOT NULL,
  terbaca BOOLEAN DEFAULT 0,
  createdAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX idx_notifikasi_userId 
ON notifikasi(userId);
```

---

### 2.5 Tabel: `user_preferences`

**Deskripsi:** Menyimpan preferensi pengguna untuk pengaturan aplikasi

| No | Nama Atribut | Tipe Data | Constraint | Keterangan |
|----|--------------|-----------|-----------:|-----------|
| 1 | id | INTEGER | PK, NOT NULL, AUTOINCREMENT | ID unik preferensi |
| 2 | userId | INTEGER | FK, NOT NULL, UNIQUE | Referensi ke tabel users |
| 3 | targetLangkah | INTEGER | DEFAULT 10000 | Target langkah per hari |
| 4 | intervalReminder | INTEGER | DEFAULT 30 | Interval reminder dalam menit |
| 5 | aktifkanNotifikasi | BOOLEAN | DEFAULT 1 | Status notifikasi (1=aktif, 0=non-aktif) |
| 6 | tema | TEXT | DEFAULT 'light' | Tema aplikasi (light/dark) |
| 7 | updatedAt | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP | Waktu update terakhir |

**SQL CREATE:**
```sql
CREATE TABLE user_preferences (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  userId INTEGER NOT NULL UNIQUE,
  targetLangkah INTEGER DEFAULT 10000,
  intervalReminder INTEGER DEFAULT 30,
  aktifkanNotifikasi BOOLEAN DEFAULT 1,
  tema TEXT DEFAULT 'light',
  updatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);
```

---

## 3. RELASI ANTAR TABEL

### 3.1 Relationship Diagram

```
┌──────────────┐         1:N        ┌──────────────────────┐
│   users      │───────────────────→│  aktivitas_fisik     │
│ (PK: id)     │                   │ (FK: userId)         │
└──────────────┘                   └──────────────────────┘


┌──────────────┐         1:N        ┌──────────────────┐
│   users      │───────────────────→│  sensor_logs     │
│ (PK: id)     │                   │ (FK: userId)     │
└──────────────┘                   └──────────────────┘


┌──────────────┐         1:N        ┌──────────────────┐
│   users      │───────────────────→│  notifikasi      │
│ (PK: id)     │                   │ (FK: userId)     │
└──────────────┘                   └──────────────────┘


┌──────────────┐         1:1        ┌──────────────────────┐
│   users      │───────────────────→│ user_preferences     │
│ (PK: id)     │                   │ (FK: userId UNIQUE)  │
└──────────────┘                   └──────────────────────┘
```

### 3.2 Deskripsi Relasi

**1. users ← aktivitas_fisik (One-to-Many)**
- Satu pengguna dapat memiliki banyak record aktivitas fisik
- Constraint: ON DELETE CASCADE (jika user dihapus, semua data aktivitasnya ikut terhapus)
- Foreign Key: `userId` pada tabel `aktivitas_fisik` mereferensikan `id` pada tabel `users`

**2. users ← sensor_logs (One-to-Many)**
- Satu pengguna dapat memiliki banyak log sensor
- Constraint: ON DELETE CASCADE
- Foreign Key: `userId` pada tabel `sensor_logs` mereferensikan `id` pada tabel `users`

**3. users ← notifikasi (One-to-Many)**
- Satu pengguna dapat menerima banyak notifikasi
- Constraint: ON DELETE CASCADE
- Foreign Key: `userId` pada tabel `notifikasi` mereferensikan `id` pada tabel `users`

**4. users ← user_preferences (One-to-One)**
- Satu pengguna memiliki satu record preferensi
- Constraint: ON DELETE CASCADE
- Foreign Key: `userId` pada tabel `user_preferences` mereferensikan `id` pada tabel `users` dengan UNIQUE constraint

---

## 4. DATA MANIPULATION

### 4.1 Query Penting

**Menampilkan aktivitas harian pengguna:**
```sql
SELECT * FROM aktivitas_fisik 
WHERE userId = ? AND tanggal = DATE('now')
ORDER BY createdAt DESC;
```

**Menampilkan statistik minggu terakhir:**
```sql
SELECT 
  tanggal,
  SUM(langkah) as total_langkah,
  SUM(jarakTempuh) as total_jarak,
  SUM(kalori) as total_kalori,
  SUM(durasiAktivitas) as total_durasi
FROM aktivitas_fisik
WHERE userId = ? AND tanggal >= DATE('now', '-7 days')
GROUP BY tanggal
ORDER BY tanggal DESC;
```

**Mengambil statistik bulanan:**
```sql
SELECT 
  strftime('%Y-%m', tanggal) as bulan,
  SUM(langkah) as total_langkah,
  AVG(langkah) as rata_rata_langkah,
  MAX(langkah) as langkah_tertinggi
FROM aktivitas_fisik
WHERE userId = ? AND tanggal >= DATE('now', '-30 days')
GROUP BY strftime('%Y-%m', tanggal)
ORDER BY bulan DESC;
```

**Mendapatkan preferensi pengguna:**
```sql
SELECT * FROM user_preferences WHERE userId = ?;
```

---

## 5. BACKUP DAN RECOVERY

### 5.1 Strategi Backup

1. **Automatic Backup:** Database secara otomatis dibuat backup setiap hari
2. **Manual Backup:** User dapat melakukan backup manual kapan saja
3. **Cloud Backup:** Opsi untuk sinkronisasi ke cloud (future enhancement)

### 5.2 Lokasi Penyimpanan

- **Database:** `/data/data/com.aktivitas_fisik/databases/aktivitas_fisik.db`
- **Backup:** `/sdcard/Download/aktivitas_fisik_backup/`

---

## 6. PERFORMA DAN OPTIMASI

### 6.1 Indeks Database

Indeks dibuat untuk mempercepat query terhadap kolom yang sering diakses:

```sql
-- Index untuk query aktivitas per user dan tanggal
CREATE INDEX idx_aktivitas_userId_tanggal 
ON aktivitas_fisik(userId, tanggal);

-- Index untuk query sensor logs
CREATE INDEX idx_sensor_logs_userId_timestamp 
ON sensor_logs(userId, timestamp);

-- Index untuk query notifikasi
CREATE INDEX idx_notifikasi_userId 
ON notifikasi(userId);
```

### 6.2 Pembatasan Data

- Sensor logs dihapus otomatis setelah 90 hari untuk menghemat storage
- Notifikasi yang sudah dibaca dihapus setelah 30 hari
- Query menggunakan LIMIT untuk mencegah memory overflow

---

## 7. INTEGRITAS DATA

### 7.1 Constraint dan Validasi

1. **Primary Key:** Setiap tabel memiliki primary key yang unik
2. **Foreign Key:** Memastikan referensial integrity
3. **NOT NULL:** Kolom penting diberi constraint NOT NULL
4. **UNIQUE:** NPM dan userId dalam user_preferences harus unik
5. **DEFAULT:** Nilai default untuk kolom tertentu
6. **CHECK:** (Untuk future enhancement) Validasi range nilai

### 7.2 Data Consistency

- Semua timestamp menggunakan UTC
- Tanggal disimpan dalam format ISO 8601 (YYYY-MM-DD)
- Nilai numerik menggunakan tipe yang sesuai (INTEGER untuk count, REAL untuk decimal)

---

## 8. MIGRASI DATABASE

### 8.1 Versioning

Database memiliki version number untuk keperluan migrasi:

```dart
const int DATABASE_VERSION = 1;
```

### 8.2 Upgrade Path

Jika ada perubahan schema di versi mendatang:

```dart
void onUpgrade(Database db, int oldVersion, int newVersion) {
  if (oldVersion < 2) {
    // Migration dari version 1 ke 2
    db.execute('''
      ALTER TABLE aktivitas_fisik 
      ADD COLUMN weather TEXT DEFAULT 'unknown'
    ''');
  }
}
```

---

## 9. SECURITY

### 9.1 Keamanan Data

1. Database disimpan secara lokal di device dengan enkripsi
2. Hanya aplikasi yang memiliki akses ke database
3. Tidak ada data sensitif yang dikirim ke server
4. User data diisolasi per akun

### 9.2 SQL Injection Prevention

Seluruh query menggunakan parameterized queries:

```dart
// ✓ Safe
db.query('users', where: 'npm = ?', whereArgs: [npm]);

// ✗ Unsafe
db.rawQuery('SELECT * FROM users WHERE npm = "$npm"');
```

---

## 10. DOKUMENTASI TABEL SUMMARY

| Tabel | Fungsi | Row | Indexes |
|-------|--------|-----|---------|
| users | Menyimpan data pengguna | 1-N | PK |
| aktivitas_fisik | Menyimpan aktivitas harian | N | FK, userId_tanggal |
| sensor_logs | Log sensor untuk analisis | N | FK, userId_timestamp |
| notifikasi | Record notifikasi | N | FK, userId |
| user_preferences | Preferensi user | 1 per user | FK (UNIQUE) |

Total: **5 tabel** dengan struktur yang teroptimasi untuk performa dan scalability.
