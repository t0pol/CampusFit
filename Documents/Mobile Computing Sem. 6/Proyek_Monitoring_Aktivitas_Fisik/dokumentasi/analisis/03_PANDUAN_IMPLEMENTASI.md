# PANDUAN IMPLEMENTASI FLUTTER
## Aplikasi Monitoring Aktivitas Fisik Mahasiswa

---

## 1. STRUKTUR FOLDER PROJECT

```
aktivitas_fisik/
├── lib/
│   ├── main.dart                      # Entry point aplikasi
│   ├── database/
│   │   └── database_helper.dart       # SQLite helper class
│   ├── models/
│   │   ├── user_model.dart            # Model User
│   │   ├── aktivitas_model.dart       # Model AktivitasFisik
│   │   └── preferences_model.dart     # Model Preferences
│   ├── providers/
│   │   ├── auth_provider.dart         # State management auth
│   │   ├── aktivitas_provider.dart    # State management aktivitas
│   │   └── sensor_provider.dart       # State management sensor
│   ├── screens/
│   │   ├── login_screen.dart          # Login & Registrasi
│   │   ├── dashboard_screen.dart      # Dashboard utama
│   │   ├── monitor_screen.dart        # Monitor real-time
│   │   ├── history_screen.dart        # Riwayat aktivitas
│   │   ├── graph_screen.dart          # Grafik aktivitas
│   │   ├── profile_screen.dart        # Profil pengguna
│   │   └── settings_screen.dart       # Pengaturan
│   ├── services/
│   │   ├── sensor_service.dart        # Sensor integration
│   │   ├── notification_service.dart  # Local notifications
│   │   └── activity_calculator.dart   # Perhitungan aktivitas
│   ├── widgets/
│   │   ├── activity_card.dart         # Card aktivitas
│   │   ├── stat_widget.dart           # Widget statistik
│   │   └── custom_charts.dart         # Custom chart widgets
│   └── utils/
│       ├── constants.dart             # Konstanta aplikasi
│       ├── extensions.dart            # Extension functions
│       └── helpers.dart               # Helper functions
├── android/                           # Konfigurasi Android
├── ios/                               # Konfigurasi iOS
├── assets/
│   └── images/                        # Gambar dan icon
├── pubspec.yaml                       # Dependencies
└── README.md                          # Dokumentasi project
```

---

## 2. MAIN.DART PENJELASAN

File main.dart adalah entry point aplikasi. Struktur:

```dart
void main() async {
  // Initialize Flutter bindings
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  
  // Initialize database
  final dbHelper = DatabaseHelper();
  await dbHelper.database;
  
  // Run app
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(prefs: prefs)),
        ChangeNotifierProvider(create: (_) => AktivitasProvider()),
        ChangeNotifierProvider(create: (_) => SensorProvider()),
      ],
      child: MaterialApp(
        // Konfigurasi theme dan routes
      ),
    );
  }
}
```

---

## 3. DATABASE IMPLEMENTATION

### DatabaseHelper Class

Bertanggung jawab untuk semua operasi database:

```dart
class DatabaseHelper {
  // Singleton pattern
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  
  factory DatabaseHelper() {
    return _instance;
  }
  
  DatabaseHelper._internal();
  
  // Database operations
  Future<int> insertUser(Map<String, dynamic> row) async { }
  Future<Map<String, dynamic>?> getUserByNpm(String npm) async { }
  Future<int> updateAktivitas(int id, Map<String, dynamic> row) async { }
  Future<List<Map<String, dynamic>>> getAktivitasByDateRange(...) async { }
}
```

---

## 4. SENSOR IMPLEMENTATION

### Step Counter Integration

```dart
class SensorService {
  StreamSubscription? _stepCounterSubscription;
  
  void startStepCounter(Function(int) onStepCount) {
    _stepCounterSubscription = Pedometer.stepCountStream.listen(
      (StepCount event) {
        onStepCount(event.steps);
      },
      onError: (error) {
        print('Step counter error: $error');
      },
    );
  }
  
  void stopStepCounter() {
    _stepCounterSubscription?.cancel();
  }
}
```

### Accelerometer Integration

```dart
class AccelerometerService {
  StreamSubscription? _accelerometerSubscription;
  
  void startAccelerometer(Function(double, double, double) onAcceleration) {
    _accelerometerSubscription = accelerometerEvents.listen((event) {
      final magnitude = sqrt(
        event.x * event.x + event.y * event.y + event.z * event.z
      );
      onAcceleration(event.x, event.y, magnitude);
    });
  }
}
```

---

## 5. ACTIVITY CALCULATION

### Perhitungan Jarak

```dart
class ActivityCalculator {
  static const double STRIDE_LENGTH = 0.75; // meter
  
  static double hitungJarak(int langkah) {
    return (langkah * STRIDE_LENGTH) / 1000; // convert to km
  }
}
```

### Perhitungan Kalori

Menggunakan formula METs (Metabolic Equivalent of Task):

```dart
static double hitungKalori(
  int langkah,
  double beratBadan,
  int durasi, // dalam menit
  int usia,
  String gender,
) {
  // Kecepatan berjalan (asumsi 1.4 m/s = 5 km/h)
  double kecepatan = (langkah * 0.75) / (durasi * 60);
  
  // METs untuk walking
  double mets = 3.5;
  if (kecepatan > 1.4) mets = 5.0; // Fast walking
  if (kecepatan > 2.0) mets = 6.0; // Very fast walking
  
  // Kalori = METs × Berat × Durasi
  double kalori = mets * beratBadan * (durasi / 60.0);
  
  return kalori;
}
```

---

## 6. STATE MANAGEMENT

### AuthProvider

Mengelola autentikasi dan data user:

```dart
class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoggedIn = false;

  Future<bool> login(String nama, String npm) async {
    var userData = await _dbHelper.getUserByNpm(npm);
    if (userData != null) {
      _currentUser = User.fromMap(userData);
      _isLoggedIn = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register(String nama, String npm, ...) async {
    final user = User(...);
    final userId = await _dbHelper.insertUser(user.toMap());
    _currentUser = user.copyWith(id: userId);
    _isLoggedIn = true;
    notifyListeners();
    return true;
  }
}
```

### AktivitasProvider

Mengelola data aktivitas:

```dart
class AktivitasProvider extends ChangeNotifier {
  AktivitasFisik? _aktivitasHariIni;

  Future<void> loadAktivitasHariIni(int userId) async {
    var data = await _dbHelper.getAktivitasHariIni(userId);
    _aktivitasHariIni = AktivitasFisik.fromMap(data);
    notifyListeners();
  }

  Future<void> updateAktivitas(int langkah, double jarak, ...) async {
    final updated = _aktivitasHariIni!.copyWith(
      langkah: langkah,
      jarakTempuh: jarak,
      kalori: kalori,
      ...
    );
    await _dbHelper.updateAktivitas(_aktivitasHariIni!.id!, updated.toMap());
    _aktivitasHariIni = updated;
    notifyListeners();
  }
}
```

---

## 7. SCREENS IMPLEMENTATION

### LoginScreen

Fitur:
- Tab untuk Login dan Registrasi
- Validasi input
- Loading state
- Error handling

```dart
class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLogin = true;

  Future<void> _handleAuth() async {
    final authProvider = context.read<AuthProvider>();
    if (_isLogin) {
      bool success = await authProvider.login(nama, npm);
      if (success) {
        // Navigate to dashboard
      }
    } else {
      bool success = await authProvider.register(nama, npm, ...);
      if (success) {
        // Navigate to dashboard
      }
    }
  }
}
```

### DashboardScreen

Fitur:
- Tampilan statistik harian
- Progress indicator
- Navigation bar
- Quick actions

```dart
class DashboardScreen extends StatefulWidget {
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AktivitasProvider>(
        builder: (context, aktivitasProvider, _) {
          final aktivitas = aktivitasProvider.aktivitasHariIni;
          // Display aktivitas data
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [...],
      ),
    );
  }
}
```

### MonitorScreen

Fitur:
- Real-time monitoring
- Start/Stop button
- Live data update
- Save data

```dart
class MonitorScreen extends StatefulWidget {
  @override
  State<MonitorScreen> createState() => _MonitorScreenState();
}

class _MonitorScreenState extends State<MonitorScreen> {
  late SensorService _sensorService;
  int _currentSteps = 0;
  DateTime? _startTime;

  @override
  void initState() {
    super.initState();
    _sensorService = SensorService();
  }

  void _startMonitoring() {
    _startTime = DateTime.now();
    _sensorService.startStepCounter((steps) {
      setState(() => _currentSteps = steps);
    });
  }

  void _stopMonitoring() {
    _sensorService.stopStepCounter();
    // Save data ke database
  }
}
```

---

## 8. NOTIFICATION IMPLEMENTATION

```dart
class NotificationService {
  static final NotificationService _instance = 
      NotificationService._internal();

  factory NotificationService() => _instance;
  NotificationService._internal();

  late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

  Future<void> initialize() async {
    flutterLocalNotificationsPlugin = 
        FlutterLocalNotificationsPlugin();

    const android = AndroidInitializationSettings(
        '@mipmap/ic_launcher');
    const iOS = DarwinInitializationSettings();
    const settings = InitializationSettings(
        android: android, iOS: iOS);

    await flutterLocalNotificationsPlugin.initialize(settings);
  }

  Future<void> showReminder(String title, String body) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'aktivitas_channel',
        'Activity Reminders',
        importance: Importance.default,
      ),
    );

    await flutterLocalNotificationsPlugin.show(
      0, title, body, details);
  }
}
```

---

## 9. PUBSPEC.YAML CONFIGURATION

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State management
  provider: ^6.1.0

  # Database
  sqflite: ^2.3.0
  path: ^1.8.3

  # Sensors
  sensors_plus: ^2.0.2
  pedometer: ^3.0.0

  # Charts
  fl_chart: ^0.65.0

  # Notifications
  flutter_local_notifications: ^17.0.0

  # Storage
  shared_preferences: ^2.2.0

  # Utilities
  intl: ^0.19.0
  google_fonts: ^6.0.0
```

---

## 10. ANDROID CONFIGURATION

### AndroidManifest.xml

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.ACTIVITY_RECOGNITION" />

<uses-feature android:name="android.hardware.sensor.accelerometer" />
<uses-feature android:name="android.hardware.sensor.step_counter" />
```

### build.gradle

```gradle
android {
    compileSdkVersion 34

    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }

    dependencies {
        implementation 'androidx.core:core:1.10.1'
    }
}
```

---

## 11. BUILD & DEPLOYMENT

### Build APK Debug

```bash
flutter build apk --debug
```

Hasil: `build/app/outputs/apk/debug/app-debug.apk`

### Build APK Release

```bash
flutter build apk --release
```

Hasil: `build/app/outputs/apk/release/app-release.apk`

### Generate keystore (production)

```bash
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key
```

---

## 12. BEST PRACTICES

1. **Performance:**
   - Gunakan Consumer hanya untuk widget yang perlu rebuild
   - Implement lazy loading untuk data besar
   - Optimize database queries dengan index

2. **Security:**
   - Tidak menyimpan password, hanya NPM
   - Validasi input di sisi client dan server
   - Encrypt sensitive data jika ada

3. **Code Quality:**
   - Follow Dart style guide
   - Comment untuk kode yang kompleks
   - Use meaningful variable names

4. **User Experience:**
   - Show loading indicators
   - Provide error messages yang jelas
   - Implement offline capabilities

---

## 13. TROUBLESHOOTING

### Problem: Step counter tidak membaca
**Solution:** Pastikan:
- Sensor support di device
- Permission sudah diberikan
- Pedometer package updated

### Problem: Database query lambat
**Solution:**
- Add indexes ke kolom yang sering diquery
- Limit query results
- Use pagination

### Problem: Notification tidak muncul
**Solution:**
- Check battery optimization settings
- Verify channel creation
- Enable notifications di app settings

---

Dokumentasi lengkap ini mencakup seluruh aspek implementasi Flutter untuk aplikasi monitoring aktivitas fisik.
