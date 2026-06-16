import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import '../services/sensor_service.dart';
import '../providers/aktivitas_provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/stat_card_widget.dart';

class MonitorScreen extends StatefulWidget {
  const MonitorScreen({Key? key}) : super(key: key);

  @override
  State<MonitorScreen> createState() => _MonitorScreenState();
}

class _MonitorScreenState extends State<MonitorScreen> {
  Timer? _saveTimer;

  @override
  void initState() {
    super.initState();
    // Auto save data every 30 seconds if monitoring is active
    _saveTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      _saveCurrentData();
    });
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    super.dispose();
  }

  void _saveCurrentData() {
    final sensor = context.read<SensorService>();
    final auth = context.read<AuthProvider>();
    final aktivitas = context.read<AktivitasProvider>();

    if (sensor.isMonitoring && auth.currentUser != null) {
      // Get current daily activity to add on top of it
      final currentActivity = aktivitas.aktivitasHariIni;
      final int newSteps = (currentActivity?.langkah ?? 0) + sensor.stepCount;
      final double newDistance = (currentActivity?.jarakTempuh ?? 0) + sensor.distance;
      final double newCalories = (currentActivity?.kalori ?? 0) + sensor.calories;
      final int newDuration = (currentActivity?.durasiAktivitas ?? 0) + sensor.durationSeconds;

      aktivitas.updateAktivitas(
        auth.currentUser!.id!,
        newSteps,
        newDistance,
        newCalories,
        newDuration,
        sensor.magnitude, // current acceleration
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('Monitoring Real-time'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            _saveCurrentData();
            Navigator.pop(context);
          },
        ),
      ),
      body: Consumer<SensorService>(
        builder: (context, sensor, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Real-time animation area
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: AppTheme.cardDark,
                    borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                    border: Border.all(
                      color: sensor.isMonitoring
                          ? AppTheme.primary.withOpacity(0.5)
                          : Colors.white.withOpacity(0.05),
                      width: 2,
                    ),
                    boxShadow: sensor.isMonitoring ? AppTheme.shadowGlow : null,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: sensor.isMonitoring
                                ? AppTheme.primary.withOpacity(0.2)
                                : Colors.white.withOpacity(0.05),
                          ),
                          child: Icon(
                            sensor.isMonitoring
                                ? Icons.directions_run_rounded
                                : Icons.accessibility_new_rounded,
                            size: 40,
                            color: sensor.isMonitoring
                                ? AppTheme.primary
                                : AppTheme.textMuted,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          sensor.isMonitoring ? 'Merekam...' : 'Siap Memulai',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: sensor.isMonitoring
                                ? AppTheme.primary
                                : AppTheme.textSecondary,
                          ),
                        ),
                        if (sensor.isMonitoring) ...[
                          const SizedBox(height: 8),
                          Text(
                            _formatDuration(sensor.durationSeconds),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textPrimary,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ]
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Stats Grid
                Row(
                  children: [
                    Expanded(
                      child: StatCardWidget(
                        label: 'Langkah Sesi Ini',
                        value: sensor.stepCount.toString(),
                        icon: Icons.nordic_walking_rounded,
                        gradient: AppTheme.primaryGradient,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: StatCardWidget(
                        label: 'Jarak (km)',
                        value: sensor.distance.toStringAsFixed(2),
                        icon: Icons.map_rounded,
                        gradient: AppTheme.cardGradient1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: StatCardWidget(
                        label: 'Kalori (kkal)',
                        value: sensor.calories.toStringAsFixed(1),
                        icon: Icons.local_fire_department_rounded,
                        gradient: AppTheme.cardGradient2,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: StatCardWidget(
                        label: 'Akselerasi (m/s²)',
                        value: sensor.magnitude.toStringAsFixed(1),
                        icon: Icons.speed_rounded,
                        gradient: AppTheme.cardGradient3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Control Button
                SizedBox(
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      if (sensor.isMonitoring) {
                        _saveCurrentData();
                        sensor.stopMonitoring();
                      } else {
                        final user = context.read<AuthProvider>().currentUser;
                        if (user != null) {
                          sensor.setUserWeight(user.beratBadan);
                        }
                        sensor.startMonitoring();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: sensor.isMonitoring
                          ? const Color(0xFFEF4444) // Red for stop
                          : AppTheme.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                      ),
                    ),
                    child: Text(
                      sensor.isMonitoring ? 'Hentikan Sesi' : 'Mulai Sesi',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _formatDuration(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    final s = seconds % 60;
    if (h > 0) {
      return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}
