import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _namaController = TextEditingController();
  final _npmController = TextEditingController();
  final _beratController = TextEditingController();
  final _usiaController = TextEditingController();
  String _gender = 'M';
  bool _isLogin = true;
  bool _isLoading = false;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _namaController.dispose();
    _npmController.dispose();
    _beratController.dispose();
    _usiaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: FadeTransition(
                opacity: _fadeAnim,
                child: SlideTransition(
                  position: _slideAnim,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: AppTheme.shadowGlow,
                        ),
                        child: const Icon(
                          Icons.directions_walk_rounded,
                          size: 42,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Monitoring',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const Text(
                        'Aktivitas Fisik',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppTheme.textSecondary,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 36),

                      // Form Card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceDark.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.08),
                          ),
                          boxShadow: AppTheme.shadowMd,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Tab switcher
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppTheme.cardDark,
                                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                              ),
                              child: Row(
                                children: [
                                  _buildTabButton('Login', _isLogin),
                                  _buildTabButton('Daftar', !_isLogin),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Name field (only visible for registration)
                            AnimatedSize(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              child: !_isLogin
                                  ? Column(
                                      children: [
                                        TextField(
                                          controller: _namaController,
                                          style: const TextStyle(color: AppTheme.textPrimary),
                                          decoration: const InputDecoration(
                                            labelText: 'Nama Lengkap',
                                            prefixIcon: Icon(Icons.person_outline_rounded),
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                      ],
                                    )
                                  : const SizedBox.shrink(),
                            ),

                            // NPM field
                            TextField(
                              controller: _npmController,
                              style: const TextStyle(color: AppTheme.textPrimary),
                              decoration: const InputDecoration(
                                labelText: 'NPM',
                                prefixIcon: Icon(Icons.badge_outlined),
                              ),
                            ),

                            // Register fields
                            AnimatedSize(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              child: !_isLogin
                                  ? Column(
                                      children: [
                                        const SizedBox(height: 14),
                                        TextField(
                                          controller: _beratController,
                                          keyboardType: TextInputType.number,
                                          style: const TextStyle(
                                              color: AppTheme.textPrimary),
                                          decoration: const InputDecoration(
                                            labelText: 'Berat Badan (kg)',
                                            prefixIcon:
                                                Icon(Icons.monitor_weight_outlined),
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        TextField(
                                          controller: _usiaController,
                                          keyboardType: TextInputType.number,
                                          style: const TextStyle(
                                              color: AppTheme.textPrimary),
                                          decoration: const InputDecoration(
                                            labelText: 'Usia (tahun)',
                                            prefixIcon: Icon(Icons.cake_outlined),
                                          ),
                                        ),
                                        const SizedBox(height: 14),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: _buildGenderButton(
                                                  'M', 'Laki-laki',
                                                  Icons.male_rounded),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: _buildGenderButton(
                                                  'F', 'Perempuan',
                                                  Icons.female_rounded),
                                            ),
                                          ],
                                        ),
                                      ],
                                    )
                                  : const SizedBox.shrink(),
                            ),
                            const SizedBox(height: 24),

                            // Submit button
                            SizedBox(
                              height: 52,
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _handleAuth,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                        AppTheme.radiusMd),
                                  ),
                                ),
                                child: _isLoading
                                    ? const SizedBox(
                                        height: 22,
                                        width: 22,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          color: Colors.white,
                                        ),
                                      )
                                    : Text(
                                        _isLogin ? 'Masuk' : 'Daftar Sekarang',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabButton(String text, bool isActive) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => _isLogin = text == 'Login');
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(AppTheme.radiusSm),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? Colors.white : AppTheme.textSecondary,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGenderButton(String value, String label, IconData icon) {
    final selected = _gender == value;
    return GestureDetector(
      onTap: () => setState(() => _gender = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primary.withOpacity(0.15) : AppTheme.cardDark,
          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
          border: Border.all(
            color: selected ? AppTheme.primary : Colors.white.withOpacity(0.08),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                size: 18,
                color: selected ? AppTheme.primary : AppTheme.textSecondary),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? AppTheme.primary : AppTheme.textSecondary,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleAuth() async {
    setState(() => _isLoading = true);

    final nama = _namaController.text.trim();
    final npm = _npmController.text.trim();

    if (npm.isEmpty || (!_isLogin && nama.isEmpty)) {
      _showSnack(_isLogin ? 'NPM tidak boleh kosong' : 'Nama dan NPM tidak boleh kosong');
      setState(() => _isLoading = false);
      return;
    }

    final authProvider = context.read<AuthProvider>();

    try {
      bool success;
      if (_isLogin) {
        success = await authProvider.login(nama, npm);
        if (!success && mounted) {
          _showSnack('NPM tidak ditemukan. Silakan daftar terlebih dahulu.');
        }
      } else {
        final berat = double.tryParse(_beratController.text) ?? 0;
        final usia = int.tryParse(_usiaController.text) ?? 0;

        if (berat <= 0 || usia <= 0) {
          _showSnack('Berat badan dan usia harus lebih dari 0');
          setState(() => _isLoading = false);
          return;
        }

        success = await authProvider.register(nama, npm, berat, usia, _gender);
        if (success && mounted) {
          _showSnack('Pendaftaran berhasil! 🎉');
        } else if (!success && mounted) {
          _showSnack('NPM sudah terdaftar. Silakan login.');
        }
      }
    } catch (e) {
      if (mounted) {
        _showSnack('Terjadi kesalahan: ${e.toString()}');
      }
    }

    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  void _showSnack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
