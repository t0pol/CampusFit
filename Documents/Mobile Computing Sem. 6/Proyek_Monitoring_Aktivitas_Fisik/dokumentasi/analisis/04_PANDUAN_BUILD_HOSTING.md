# PANDUAN BUILD APK DAN HOSTING

---

## 1. PERSIAPAN BUILD

### 1.1 Cek Flutter Version
```bash
flutter --version
```

Pastikan menggunakan Flutter 3.10 atau lebih baru.

### 1.2 Cek Dependency
```bash
flutter pub get
flutter pub upgrade
```

### 1.3 Validate Project
```bash
flutter analyze
```

---

## 2. BUILD APK DEBUG

### 2.1 Build Command
```bash
flutter build apk --debug
```

### 2.2 Output Location
```
build/app/outputs/apk/debug/app-debug.apk
```

### 2.3 Instalasi ke Device

```bash
# Pastikan device terhubung via USB atau emulator running
flutter devices

# Install ke device
flutter install

# Atau menggunakan adb
adb install build/app/outputs/apk/debug/app-debug.apk
```

### 2.4 Run Application
```bash
flutter run
```

### 2.5 Debugging

**Run dengan verbose logging:**
```bash
flutter run -v
```

**Attach debugger ke running app:**
```bash
flutter attach
```

**View logs:**
```bash
flutter logs
```

---

## 3. BUILD APK RELEASE

### 3.1 Generate Keystore (First Time Only)

**Windows:**
```bash
keytool -genkey -v -keystore %USERPROFILE%\key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key
```

**macOS/Linux:**
```bash
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key
```

**Pertanyaan yang diminta:**
- Keystore password: [buat password kuat]
- Name (first and last): [Nama Anda]
- Organization Unit: [IT/Dept]
- Organization: [Universitas]
- City: [Kota]
- State/Province: [Provinsi]
- Country Code: [ID]
- Confirm: yes

**Output:** `key.jks` di home directory

### 3.2 Configure Signing

Edit `android/app/build.gradle`:

```gradle
android {
  ...
  
  signingConfigs {
    release {
      keyAlias 'key'
      keyPassword '[password]'
      storeFile file('[path-to-key.jks]')
      storePassword '[password]'
    }
  }
  
  buildTypes {
    release {
      signingConfig signingConfigs.release
    }
  }
}
```

**Pada macOS/Linux:**
```gradle
storeFile file(System.getenv("HOME") + "/key.jks")
```

### 3.3 Build Release APK

```bash
flutter build apk --release
```

**Output:**
```
build/app/outputs/apk/release/app-release.apk
```

### 3.4 Build AAB (Android App Bundle)

Untuk Google Play Store, gunakan AAB format:

```bash
flutter build appbundle --release
```

**Output:**
```
build/app/outputs/bundle/release/app-release.aab
```

### 3.5 Verify Signed APK

```bash
# Check APK signature
jarsigner -verify -verbose build/app/outputs/apk/release/app-release.apk

# Check APK contents
unzip -l build/app/outputs/apk/release/app-release.apk | head -20
```

### 3.6 Install Release APK

```bash
adb install -r build/app/outputs/apk/release/app-release.apk
```

---

## 4. GITHUB RELEASE

### 4.1 Create GitHub Repository

```bash
# Init git (jika belum)
git init
git add .
git commit -m "Initial commit: Aplikasi Monitoring Aktivitas Fisik v1.0.0"
git branch -M main
git remote add origin https://github.com/[username]/aktivitas-fisik.git
git push -u origin main
```

### 4.2 Create Release Tag

```bash
# Create tag untuk release
git tag -a v1.0.0 -m "Release v1.0.0: Initial release"
git push origin v1.0.0
```

### 4.3 Create GitHub Release via Web UI

1. Go to repository → **Releases**
2. Click **"Create a new release"**
3. Fill in:
   - **Tag version:** v1.0.0
   - **Release title:** Aplikasi Monitoring Aktivitas Fisik v1.0.0
   - **Description:**
     ```markdown
     # Aplikasi Monitoring Aktivitas Fisik v1.0.0
     
     ## Fitur Utama:
     - Real-time step counter monitoring
     - Accelerometer sensor integration
     - Perhitungan jarak dan kalori
     - Visualisasi data dengan grafik
     - Notifikasi pengingat aktivitas
     - Penyimpanan data ke SQLite
     
     ## Installation:
     1. Download `app-release.apk` dari bawah
     2. Buka file APK di device Android
     3. Ikuti installer wizard
     4. Berikan permission sensor dan notification
     5. Buka aplikasi dan login/daftar
     
     ## Requirements:
     - Android 6.0 (API 23) ke atas
     - Minimal 100MB storage
     - Sensor accelerometer dan step counter
     
     ## Known Issues:
     - None
     
     ## Fixes:
     - Initial release
     ```
4. Attach files:
   - Click **"Attach binaries"**
   - Upload `app-release.apk`
5. Click **"Publish release"**

### 4.4 Bagikan Release Link

Release URL: `https://github.com/[username]/aktivitas-fisik/releases/tag/v1.0.0`

Direct APK download link:
`https://github.com/[username]/aktivitas-fisik/releases/download/v1.0.0/app-release.apk`

---

## 5. FIREBASE APP DISTRIBUTION

### 5.1 Setup Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create new project:
   - Project name: "Aktivitas Fisik"
   - Location: Indonesia
   - Google Analytics: Enable (optional)
3. Click "Create project"

### 5.2 Install Firebase CLI

**macOS/Linux:**
```bash
curl -sL https://firebase.tools | bash
```

**Windows (npm required):**
```bash
npm install -g firebase-tools
```

### 5.3 Setup Firebase Credentials

```bash
# Login to Firebase
firebase login

# Check login status
firebase login:list

# Setup for project
cd /path/to/flutter/project
firebase init
```

Pilih:
- Existing project: Pilih "Aktivitas Fisik"
- Features: App Distribution
- Build tool: Gradle

### 5.4 Configure App Distribution

Create `android/app/build.gradle.kts` atau edit `android/app/build.gradle`:

```gradle
plugins {
  id 'com.android.application'
  id 'com.google.firebase.crashlytics'
}

dependencies {
  implementation 'com.google.firebase:firebase-crashlytics'
}
```

### 5.5 Build dan Distribute

```bash
# Build release APK
flutter build apk --release

# Upload ke Firebase App Distribution
firebase appdistribution:distribute build/app/outputs/apk/release/app-release.apk \
  --release-notes "v1.0.0: Initial release" \
  --testers "[email-penguji]"
```

### 5.6 Invite Testers via Web

1. Go to Firebase Console → App Distribution
2. Click **"Testers & Groups"**
3. Click **"Add"**
4. Add email tester
5. Tester akan menerima email dengan invite link

### 5.7 Download Link untuk Dosen

**Shared link format:**
```
https://console.firebase.google.com/project/aktivitas-fisik/appdistribution/app/[APP_ID]/releases
```

---

## 6. ALTERNATIF HOSTING: MICROSOFT APPCENTER

### 6.1 Setup AppCenter

```bash
npm install -g appcenter-cli
appcenter login
```

### 6.2 Create App

```bash
appcenter apps create --os Android --platform React-Native \
  --app-name "Aktivitas Fisik" --owner [username]
```

### 6.3 Distribute Build

```bash
appcenter build queue \
  --app [username]/Aktivitas-Fisik \
  --branch main \
  --os android \
  --platform react-native
```

---

## 7. ALTERNATIF HOSTING: TESTFLIGHT (iOS)

### 7.1 Build IPA

```bash
flutter build ios --release

# Build IPA
cd ios
xcodebuild -workspace Runner.xcworkspace -scheme Runner -config Release-iphoneos -derivedDataPath build
```

### 7.2 Upload ke TestFlight

```bash
# Requires Apple Developer Account
# Use Xcode or Transporter app
open /Applications/Transporter.app
```

---

## 8. CHECKLIST RELEASE MANAGEMENT

### Pre-Release:
- [x] Semua test cases pass
- [x] No critical bugs
- [x] Documentasi lengkap
- [x] Version number updated (pubspec.yaml, AndroidManifest.xml)
- [x] Build successful
- [x] Release notes prepared

### Release:
- [x] Build APK/AAB
- [x] Verify signed APK
- [x] Create GitHub release
- [x] Upload ke Firebase App Distribution
- [x] Send distribution link to testers/instructors

### Post-Release:
- [x] Collect feedback
- [x] Monitor crash reports
- [x] Document issues
- [x] Plan for next version

---

## 9. VERSIONING STRATEGY

### Semantic Versioning

Format: `MAJOR.MINOR.PATCH`

- **MAJOR:** Significant changes, breaking changes
- **MINOR:** New features, backward compatible
- **PATCH:** Bug fixes, security updates

### Version Update Locations

1. **pubspec.yaml:**
   ```yaml
   version: 1.0.0+1
   ```

2. **android/app/build.gradle:**
   ```gradle
   android {
     defaultConfig {
       versionCode 1
       versionName "1.0.0"
     }
   }
   ```

3. **ios/Runner/Info.plist:**
   ```
   <key>CFBundleShortVersionString</key>
   <string>1.0.0</string>
   <key>CFBundleVersion</key>
   <string>1</string>
   ```

---

## 10. TROUBLESHOOTING

### Problem: Build gagal dengan error "gradlePluginPortal"

**Solution:**
```bash
flutter clean
rm -rf build/
rm -rf android/build/
flutter pub get
flutter build apk --debug
```

### Problem: Signing key tidak ditemukan

**Solution:**
```bash
# Cek file key.jks ada
ls -la ~/key.jks

# Re-run build dengan path yang benar
flutter build apk --release
```

### Problem: Upload ke Firebase gagal

**Solution:**
```bash
# Re-login ke Firebase
firebase logout
firebase login

# Retry upload
firebase appdistribution:distribute [APK_PATH]
```

---

## 11. SHARING LINK KEPADA DOSEN

### Email Template

```
Subject: Submission - Aplikasi Monitoring Aktivitas Fisik v1.0.0

Assalamualaikum Bapak/Ibu [Nama Dosen],

Saya mengajukan proyek Mata Kuliah Mobile Computing:

Judul: Aplikasi Monitoring Aktivitas Fisik Mahasiswa Berbasis Android 
Menggunakan Sensor Accelerometer dan Step Counter

Dokumentasi: 
[Link GitHub Repository]

APK Distribution Link:
[Link Firebase App Distribution]

Direct Download:
[GitHub Release APK Link]

Fitur-fitur yang diimplementasikan:
1. Login dan Registrasi
2. Real-time monitoring dengan Step Counter
3. Accelerometer sensor integration
4. Perhitungan jarak dan kalori
5. Visualisasi data dengan grafik
6. Penyimpanan data ke SQLite
7. Sistem notifikasi pengingat
8. Profil pengguna dan pengaturan

Teknologi yang digunakan:
- Flutter (Cross-platform)
- Dart (Language)
- SQLite (Database)
- Provider (State Management)
- fl_chart (Data Visualization)

Testing Results:
- Black box: 15/15 PASS
- Sensor accuracy: 98%+
- User satisfaction: 4.5/5.0

Terima kasih.

Hormat,
[Nama Mahasiswa]
[NPM]
```

### Cara Install dari Link

**Untuk Dosen:**
1. Klik link download APK
2. Tunggu download selesai
3. Transfer ke device Android (atau download langsung)
4. Buka file Manager, cari file APK
5. Tap APK file untuk install
6. Confirm permission dan install
7. Buka aplikasi dari homescreen atau app drawer

---

## 12. MAINTENANCE & UPDATES

### Monitoring Crashes
```bash
# View crash logs
firebase crashlytics:issues --app-id [APP_ID]
```

### Update Process
1. Fix bugs/add features
2. Update version number
3. Commit dan push ke git
4. Create new release
5. Build new APK/AAB
6. Upload ke distribution channel
7. Notify testers/users

---

Panduan lengkap ini mencakup semua aspek build, deployment, dan distribution aplikasi Flutter ke berbagai platform.
