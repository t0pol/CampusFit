import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'providers/auth_provider.dart';
import 'providers/aktivitas_provider.dart';
import 'database/database_helper.dart';
import 'utils/app_theme.dart';
import 'services/sensor_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final dbHelper = DatabaseHelper();
  await dbHelper.database;
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;

  const MyApp({Key? key, required this.prefs}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(prefs: prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => AktivitasProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => SensorService(),
        ),
      ],
      child: MaterialApp(
        title: 'Monitoring Aktivitas Fisik',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme, // Using our new premium dark theme
        home: Consumer<AuthProvider>(
          builder: (context, authProvider, _) {
            if (authProvider.isLoggedIn) {
              return const DashboardScreen();
            } else {
              return const LoginScreen();
            }
          },
        ),
      ),
    );
  }
}
