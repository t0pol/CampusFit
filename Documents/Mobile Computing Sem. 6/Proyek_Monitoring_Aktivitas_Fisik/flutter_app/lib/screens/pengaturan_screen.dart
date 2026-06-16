import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class PengaturanScreen extends StatefulWidget {
  const PengaturanScreen({Key? key}) : super(key: key);

  @override
  State<PengaturanScreen> createState() => _PengaturanScreenState();
}

class _PengaturanScreenState extends State<PengaturanScreen> {
  double _targetSteps = 10000;
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceDark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pengaturan',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 32),

              _buildSectionHeader('Preferensi Target'),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.cardDark,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Target Langkah Harian',
                          style: TextStyle(color: AppTheme.textPrimary, fontSize: 16),
                        ),
                        Text(
                          '${_targetSteps.toInt()}',
                          style: const TextStyle(
                            color: AppTheme.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SliderTheme(
                      data: SliderThemeData(
                        activeTrackColor: AppTheme.primary,
                        inactiveTrackColor: AppTheme.primary.withOpacity(0.2),
                        thumbColor: AppTheme.primary,
                        overlayColor: AppTheme.primary.withOpacity(0.1),
                      ),
                      child: Slider(
                        value: _targetSteps,
                        min: 3000,
                        max: 20000,
                        divisions: 17,
                        onChanged: (val) {
                          setState(() => _targetSteps = val);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              _buildSectionHeader('Notifikasi & Sistem'),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardDark,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                ),
                child: Column(
                  children: [
                    SwitchListTile(
                      value: _notificationsEnabled,
                      onChanged: (val) {
                        setState(() => _notificationsEnabled = val);
                      },
                      title: const Text('Notifikasi Pengingat', style: TextStyle(color: AppTheme.textPrimary)),
                      subtitle: const Text('Ingatkan jika kurang bergerak', style: TextStyle(color: AppTheme.textSecondary)),
                      activeColor: AppTheme.primary,
                      secondary: const Icon(Icons.notifications_active_rounded, color: AppTheme.textSecondary),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.dark_mode_rounded, color: AppTheme.textSecondary),
                      title: const Text('Tema Gelap', style: TextStyle(color: AppTheme.textPrimary)),
                      trailing: Switch(
                        value: true, // Hardcoded for this UI upgrade
                        onChanged: (val) {},
                        activeColor: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              _buildSectionHeader('Tentang'),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.cardDark,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                ),
                child: const ListTile(
                  leading: Icon(Icons.info_outline_rounded, color: AppTheme.textSecondary),
                  title: Text('Versi Aplikasi', style: TextStyle(color: AppTheme.textPrimary)),
                  trailing: Text('1.0.0', style: TextStyle(color: AppTheme.textSecondary)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
