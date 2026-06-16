import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/aktivitas_provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_theme.dart';
import 'package:intl/intl.dart';

class RiwayatScreen extends StatefulWidget {
  const RiwayatScreen({Key? key}) : super(key: key);

  @override
  State<RiwayatScreen> createState() => _RiwayatScreenState();
}

class _RiwayatScreenState extends State<RiwayatScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadHistory();
    });
  }

  Future<void> _loadHistory() async {
    final auth = context.read<AuthProvider>();
    final aktivitas = context.read<AktivitasProvider>();

    if (auth.currentUser != null) {
      // Load last 30 days
      final end = DateTime.now();
      final start = end.subtract(const Duration(days: 30));
      await aktivitas.loadRiwayat(auth.currentUser!.id!, start, end);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      appBar: AppBar(
        title: const Text('Riwayat Aktivitas'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<AktivitasProvider>(
        builder: (context, provider, _) {
          final riwayat = provider.riwayatAktivitas;

          if (riwayat.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history_rounded, size: 80, color: AppTheme.textMuted.withOpacity(0.3)),
                  const SizedBox(height: 16),
                  const Text(
                    'Belum ada riwayat aktivitas',
                    style: TextStyle(color: AppTheme.textSecondary, fontSize: 16),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: riwayat.length,
            separatorBuilder: (_, __) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final item = riwayat[index];
              final dateStr = DateFormat('dd MMM yyyy').format(item.tanggal);
              final isToday = item.tanggal.day == DateTime.now().day &&
                  item.tanggal.month == DateTime.now().month;

              return Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardDark,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                  border: isToday ? Border.all(color: AppTheme.primary, width: 1) : null,
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isToday ? 'Hari Ini' : dateStr,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: isToday ? AppTheme.primary : AppTheme.textPrimary,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                          ),
                          child: Text(
                            '${item.langkah} langkah',
                            style: const TextStyle(
                              color: AppTheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildMiniStat(Icons.map_rounded, '${item.jarakTempuh.toStringAsFixed(1)} km'),
                        _buildMiniStat(Icons.local_fire_department_rounded, '${item.kalori.toStringAsFixed(0)} kcal'),
                        _buildMiniStat(Icons.timer_rounded, '${(item.durasiAktivitas / 60).toStringAsFixed(0)} mnt'),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildMiniStat(IconData icon, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.textSecondary),
        const SizedBox(width: 4),
        Text(value, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
      ],
    );
  }
}
