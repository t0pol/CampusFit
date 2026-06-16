import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  final SharedPreferences prefs;
  final DatabaseHelper _dbHelper = DatabaseHelper();

  User? _currentUser;
  bool _isLoggedIn = false;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;

  AuthProvider({required this.prefs}) {
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final userId = prefs.getInt('user_id');
    if (userId != null) {
      final userData = await _dbHelper.getUserById(userId);
      if (userData != null) {
        _currentUser = User.fromMap(userData);
        _isLoggedIn = true;
        notifyListeners();
      }
    }
  }

  Future<bool> login(String nama, String npm) async {
    try {
      var userData = await _dbHelper.getUserByNpm(npm);

      if (userData != null) {
        _currentUser = User.fromMap(userData);
        await prefs.setInt('user_id', userData['id'] as int);
        await prefs.setString('user_npm', npm);
        _isLoggedIn = true;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register(String nama, String npm, double beratBadan, int usia,
      String gender) async {
    try {
      final user = User(
        nama: nama,
        npm: npm,
        beratBadan: beratBadan,
        usia: usia,
        gender: gender,
      );

      final userId = await _dbHelper.insertUser(user.toMap());

      await _dbHelper.insertOrUpdatePreferences(userId, {
        'targetLangkah': 10000,
        'intervalReminder': 30,
        'aktifkanNotifikasi': 1,
      });

      _currentUser = user.copyWith(id: userId);
      await prefs.setInt('user_id', userId);
      await prefs.setString('user_npm', npm);
      _isLoggedIn = true;
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    _isLoggedIn = false;
    await prefs.remove('user_id');
    await prefs.remove('user_npm');
    notifyListeners();
  }

  Future<bool> updateProfile(
      double beratBadan, int usia, String gender) async {
    if (_currentUser == null) return false;

    try {
      final updatedUser = _currentUser!.copyWith(
        beratBadan: beratBadan,
        usia: usia,
        gender: gender,
        updatedAt: DateTime.now(),
      );

      await _dbHelper.updateUser(_currentUser!.id!, updatedUser.toMap());
      _currentUser = updatedUser;
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }
}
