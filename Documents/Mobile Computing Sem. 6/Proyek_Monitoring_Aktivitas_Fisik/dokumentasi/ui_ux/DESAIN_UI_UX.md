# DESAIN UI/UX
## Aplikasi Monitoring Aktivitas Fisik Mahasiswa

---

## 1. OVERVIEW DESAIN

Aplikasi dirancang dengan prinsip **Material Design 3** dengan warna yang cerah, modern, dan mudah dipahami. Desain fokus pada kemudahan penggunaan dan visualisasi data yang jelas.

### Skema Warna Utama:
- **Primary Color:** #2196F3 (Blue)
- **Secondary Color:** #FF9800 (Orange)
- **Accent Color:** #4CAF50 (Green)
- **Background:** #F5F5F5 (Light Gray)
- **Text Primary:** #212121 (Dark Gray)
- **Text Secondary:** #757575 (Gray)
- **Success:** #4CAF50 (Green)
- **Warning:** #FFC107 (Amber)
- **Error:** #F44336 (Red)

---

## 2. WIREFRAME HALAMAN

### 2.1 Wireframe - Login Screen

```
┌─────────────────────────────────┐
│        AKTIVITAS FISIK          │
│     (Logo & Judul Aplikasi)     │
│                                 │
│                                 │
│  ┌──────────────────────────┐  │
│  │ Nama:                    │  │
│  │ [________________]       │  │
│  │                          │  │
│  │ NPM:                     │  │
│  │ [________________]       │  │
│  │                          │  │
│  │  ┌──────────────────────┐ │  │
│  │  │  LOGIN               │ │  │
│  │  └──────────────────────┘ │  │
│  │                          │  │
│  │  Belum punya akun?       │  │
│  │  [Buat Akun Baru]        │  │
│  └──────────────────────────┘  │
│                                 │
└─────────────────────────────────┘
```

### 2.2 Wireframe - Dashboard

```
┌─────────────────────────────────┐
│ Dashboard         [☰] [👤]     │
├─────────────────────────────────┤
│ Hari ini, Anda sudah ...        │
│                                 │
│ ┌───────────────────────────┐  │
│ │  Langkah: 8,234 / 10,000  │  │
│ │  ████████░ 82%            │  │
│ └───────────────────────────┘  │
│                                 │
│ ┌──────┬──────────┬──────────┐ │
│ │Jarak │  Kalori  │ Durasi   │ │
│ │ 6.2  │  350     │  1 jam   │ │
│ │ km   │  kkal    │  30 min  │ │
│ └──────┴──────────┴──────────┘ │
│                                 │
│ ┌───────────────────────────┐  │
│ │ [Monitor] [Riwayat]       │  │
│ │ [Grafik] [Pengaturan]     │  │
│ └───────────────────────────┘  │
│                                 │
│ ┌───────────────────────────┐  │
│ │ Motivasi Harian:          │  │
│ │ "Terus semangat! Sudah    │  │
│ │  mencapai 82% target."    │  │
│ └───────────────────────────┘  │
│                                 │
├─────────────────────────────────┤
│ [🏠] [📊] [👤] [⚙]            │
└─────────────────────────────────┘
```

### 2.3 Wireframe - Monitor Real-time

```
┌─────────────────────────────────┐
│ Monitor Aktivitas  [←]          │
├─────────────────────────────────┤
│                                 │
│    ╭─────────────────╮          │
│    │     8,234       │          │
│    │   LANGKAH       │          │
│    ╰─────────────────╯          │
│                                 │
│    Gerakan Terdeteksi:  Aktif   │
│    ▓▓▓▓▓▓▓░░░░░░░░░░░          │
│                                 │
│ ┌────────────────────────────┐ │
│ │ Jarak:        6.18 km      │ │
│ │ Kalori:       350 kkal     │ │
│ │ Durasi:       1j 30m       │ │
│ │ Kecepatan:    4.1 km/h     │ │
│ └────────────────────────────┘ │
│                                 │
│ ┌────────────────────────────┐ │
│ │ Akselerasi Rata-rata:      │ │
│ │ ▓▓▓▓▓░░░░░░░░░░░░░░░░ 5.2 │ │
│ │ m/s²                       │ │
│ └────────────────────────────┘ │
│                                 │
│  ┌────────────────────────────┐ │
│  │ ⏱ HENTIKAN MONITORING       │ │
│  └────────────────────────────┘ │
│                                 │
└─────────────────────────────────┘
```

### 2.4 Wireframe - Riwayat Aktivitas

```
┌─────────────────────────────────┐
│ Riwayat Aktivitas  [←]          │
├─────────────────────────────────┤
│ Pilih Periode:                  │
│ [Hari] [Minggu] [Bulan]        │
│                                 │
│ 15 Juni 2024                    │
│ ┌───────────────────────────┐  │
│ │ 🏃 8,234 langkah         │  │
│ │ 📏 6.2 km               │  │
│ │ 🔥 350 kkal             │  │
│ │ ⏱ 1j 30m                │  │
│ └───────────────────────────┘  │
│                                 │
│ 14 Juni 2024                    │
│ ┌───────────────────────────┐  │
│ │ 🏃 5,421 langkah         │  │
│ │ 📏 4.1 km               │  │
│ │ 🔥 210 kkal             │  │
│ │ ⏱ 58m                   │  │
│ └───────────────────────────┘  │
│                                 │
│ 13 Juni 2024                    │
│ ┌───────────────────────────┐  │
│ │ 🏃 12,156 langkah        │  │
│ │ 📏 9.1 km               │  │
│ │ 🔥 520 kkal             │  │
│ │ ⏱ 2j 15m                │  │
│ └───────────────────────────┘  │
│                                 │
├─────────────────────────────────┤
│ [🏠] [📊] [👤] [⚙]            │
└─────────────────────────────────┘
```

### 2.5 Wireframe - Grafik Aktivitas

```
┌─────────────────────────────────┐
│ Grafik Aktivitas   [←]          │
├─────────────────────────────────┤
│ Metrik: [Langkah] [Kalori]     │
│ Periode: [7 Hari] [30 Hari]    │
│                                 │
│ Langkah Per Hari (7 Hari)      │
│                                 │
│  15k │       ╱╲                │
│  10k │   ╱╲ ╱  ╲   ╱╲          │
│   5k │  ╱  ╲    ╲ ╱  ╲        │
│   0k ├──┴────┴───┴────┴──      │
│      │ Sen Sel Rab Kam Jum    │
│                                 │
│ ┌───────────────────────────┐  │
│ │ Total Minggu: 54,234      │  │
│ │ Rata-rata: 7,748          │  │
│ │ Tertinggi: 12,156 (13 Jun)│  │
│ │ Terendah: 3,421 (12 Jun)  │  │
│ └───────────────────────────┘  │
│                                 │
├─────────────────────────────────┤
│ [🏠] [📊] [👤] [⚙]            │
└─────────────────────────────────┘
```

### 2.6 Wireframe - Profil Pengguna

```
┌─────────────────────────────────┐
│ Profil Pengguna    [←] [✏️]    │
├─────────────────────────────────┤
│                                 │
│      ┌──────────────────┐       │
│      │                  │       │
│      │  [👤 Avatar]     │       │
│      │                  │       │
│      └──────────────────┘       │
│                                 │
│ Nama:      Ahmad Ramadhani      │
│ NPM:       2021061001           │
│ Berat:     70 kg                │
│ Usia:      20 tahun             │
│ Gender:    Laki-laki            │
│                                 │
│ ┌───────────────────────────┐  │
│ │ Total Langkah: 234,567    │  │
│ │ Total Kalori: 12,345 kkal │  │
│ │ Rata-rata/hari: 8,234     │  │
│ └───────────────────────────┘  │
│                                 │
│  ┌────────────────────────────┐ │
│  │ [Edit Profil]              │ │
│  │ [Ubah Password]            │ │
│  │ [Pengaturan Notifikasi]    │ │
│  └────────────────────────────┘ │
│                                 │
│  ┌────────────────────────────┐ │
│  │ [Logout]                   │ │
│  └────────────────────────────┘ │
│                                 │
├─────────────────────────────────┤
│ [🏠] [📊] [👤] [⚙]            │
└─────────────────────────────────┘
```

### 2.7 Wireframe - Pengaturan

```
┌─────────────────────────────────┐
│ Pengaturan         [←]          │
├─────────────────────────────────┤
│                                 │
│ AKTIVITAS                       │
│ ┌───────────────────────────┐  │
│ │ Target Langkah/Hari       │  │
│ │ [_____________] 10,000    │  │
│ └───────────────────────────┘  │
│                                 │
│ NOTIFIKASI                      │
│ ┌───────────────────────────┐  │
│ │ ☑ Aktifkan Notifikasi     │  │
│ │   Interval: [__] 30 menit │  │
│ └───────────────────────────┘  │
│                                 │
│ TAMPILAN                        │
│ ┌───────────────────────────┐  │
│ │ Tema: [Light] [🔴Dark]    │  │
│ │ Bahasa: [ID] [EN]         │  │
│ └───────────────────────────┘  │
│                                 │
│ DATA                            │
│ ┌───────────────────────────┐  │
│ │ [Backup Data]             │  │
│ │ [Hapus Data Lama]         │  │
│ │ [Reset Aplikasi]          │  │
│ └───────────────────────────┘  │
│                                 │
│ TENTANG                         │
│ ┌───────────────────────────┐  │
│ │ Versi: 1.0.0              │  │
│ │ [Tentang Aplikasi]        │  │
│ │ [Kebijakan Privasi]       │  │
│ └───────────────────────────┘  │
│                                 │
├─────────────────────────────────┤
│ [🏠] [📊] [👤] [⚙]            │
└─────────────────────────────────┘
```

---

## 3. PENJELASAN DESAIN UI

### Prinsip Desain Utama:
1. **Simplicity:** Interface yang sederhana dan tidak ramai
2. **Clarity:** Informasi disajikan dengan jelas dan mudah dipahami
3. **Consistency:** Gaya visual yang konsisten di seluruh aplikasi
4. **Accessibility:** Desain yang ramah untuk pengguna dengan berbagai kemampuan
5. **User-Centered:** Fokus pada kebutuhan pengguna

### Elemen UI Utama:

**Bottom Navigation Bar:**
- Navigasi utama aplikasi dengan 4 tab
- Icon yang jelas dan mudah dikenali
- Highlight untuk tab yang aktif

**Card Component:**
- Digunakan untuk menampilkan data atau informasi
- Shadow dan border radius untuk depth
- White background dengan padding yang cukup

**Progress Indicators:**
- Progress bar untuk menampilkan pencapaian target
- Circular progress untuk langkah
- Color coding (hijau=good, orange=medium, red=low)

**Floating Action Button (FAB):**
- FAB untuk action penting seperti mulai monitoring
- Warna accent (blue) untuk menonjol
- Tooltip untuk menjelaskan action

**Typography:**
- Headline: Roboto, 24sp, bold
- Subtitle: Roboto, 16sp, medium
- Body: Roboto, 14sp, regular
- Caption: Roboto, 12sp, regular

---

## 4. STRUKTUR NAVIGASI APLIKASI

```
                      ┌─── Login Screen
                      │
                      ▼
        ┌───────── Dashboard ────────┐
        │                             │
        ▼                             ▼
    Saat Tidak                  Saat Telah
    Memilih Menu            Memilih Menu
        │                         │
        ├─→ [🏠 Home]────────────┤
        │   (Dashboard Default)  │
        │                        │
        ├─→ [📊 Aktivitas]──────┤
        │   ├─ Monitor Real-time │
        │   ├─ Riwayat          │
        │   └─ Grafik           │
        │                        │
        ├─→ [👤 Profil]────────┤
        │   ├─ Lihat Profil     │
        │   └─ Edit Profil      │
        │                        │
        └─→ [⚙ Pengaturan]─────┤
            ├─ Notifikasi       │
            ├─ Tampilan         │
            ├─ Backup Data      │
            └─ Logout           │
```

---

## 5. FLOW USER INTERACTION

### Flow: Login → Dashboard → Monitor

```
User Membuka Aplikasi
    ↓
[Login Screen]
    ↓
Input Nama & NPM
    ↓
Tekan Login
    ↓
Validasi Data ──→ Valid? ──→ Simpan Session
    ↓                              ↓
[Dashboard]  ←────────────────────┘
    ↓
Pilih "Monitor Aktivitas"
    ↓
[Monitor Real-time Screen]
    ↓
Sensor Mulai Monitoring
    ↓
Update Data Per Detik
    ↓
Tekan "Hentikan"
    ↓
Data Disimpan ke Database
    ↓
[Kembali ke Dashboard]
```

---

## 6. DESAIN RESPONSIF

### Breakpoints:
- **Mobile Portrait:** 360dp - 599dp (max width)
- **Mobile Landscape:** 800dp - 959dp
- **Tablet:** 600dp ke atas

### Adaptive Layout:
- Pada portrait: Full-width cards
- Pada landscape: 2-column layout
- Font size adjust berdasarkan screen size

---

## 7. ACCESSIBILITY

### Guidelines:
1. **Contrast Ratio:** Minimal 4.5:1 untuk text
2. **Touch Target Size:** Minimal 48x48 dp untuk buttons
3. **Icon Labels:** Semua icon memiliki text labels
4. **Screen Reader Support:** Semua element diberi accessible labels
5. **Color Accessibility:** Tidak hanya rely pada warna

---

## 8. ANIMATION & TRANSITION

### Animation Usage:
- **Entrance Animation:** Slide fade untuk screen transition
- **Loading Animation:** Spinner untuk loading data
- **Data Update:** Fade transition untuk perubahan data
- **Button Feedback:** Ripple effect untuk tap feedback

### Durasi Animation:
- Quick animations: 100ms
- Standard animations: 300ms
- Slow animations: 500ms

---

## 9. DARK MODE

### Dark Mode Colors:
- **Background:** #121212
- **Surface:** #1E1E1E
- **Primary:** #BB86FC
- **Text Primary:** #FFFBFE
- **Text Secondary:** #CFD8DC

---

## 10. DESIGN CONSISTENCY CHECKLIST

- ✓ Warna konsisten di semua screen
- ✓ Typography konsisten
- ✓ Spacing dan padding konsisten
- ✓ Icon style konsisten
- ✓ Button style konsisten
- ✓ Navigation konsisten
- ✓ Error handling UI konsisten
- ✓ Loading state UI konsisten
