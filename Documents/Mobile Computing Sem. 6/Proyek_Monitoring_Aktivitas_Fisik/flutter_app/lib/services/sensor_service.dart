import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:sensors_plus/sensors_plus.dart';

class SensorService extends ChangeNotifier {
  // Accelerometer data
  double _accX = 0.0;
  double _accY = 0.0;
  double _accZ = 0.0;
  double _magnitude = 0.0;

  // Step counter
  int _stepCount = 0;
  int _initialStepCount = -1;
  int _sessionSteps = 0;

  // Calculated values
  double _distance = 0.0; // in km
  double _calories = 0.0; // in kkal
  int _durationSeconds = 0;
  double _userWeight = 70.0; // default weight

  // State
  bool _isMonitoring = false;
  DateTime? _startTime;
  Timer? _durationTimer;

  // Stream subscriptions
  StreamSubscription? _accelerometerSub;
  StreamSubscription? _stepCounterSub;

  // Step detection from accelerometer
  double _lastMagnitude = 0.0;
  int _accelerometerSteps = 0;
  bool _isPeakDetected = false;
  static const double _stepThreshold = 12.0;
  static const double _minThreshold = 8.0;

  // Getters
  double get accX => _accX;
  double get accY => _accY;
  double get accZ => _accZ;
  double get magnitude => _magnitude;
  int get stepCount => _sessionSteps > 0 ? _sessionSteps : _accelerometerSteps;
  double get distance => _distance;
  double get calories => _calories;
  int get durationSeconds => _durationSeconds;
  bool get isMonitoring => _isMonitoring;

  void setUserWeight(double weight) {
    _userWeight = weight;
  }

  void startMonitoring() {
    if (_isMonitoring) return;
    _isMonitoring = true;
    _startTime = DateTime.now();
    _accelerometerSteps = 0;
    _sessionSteps = 0;
    _initialStepCount = -1;
    _distance = 0.0;
    _calories = 0.0;
    _durationSeconds = 0;

    // Start accelerometer
    _accelerometerSub = accelerometerEventStream(
      samplingPeriod: const Duration(milliseconds: 100),
    ).listen((event) {
      _accX = event.x;
      _accY = event.y;
      _accZ = event.z;
      _magnitude = sqrt(event.x * event.x + event.y * event.y + event.z * event.z);

      // Simple step detection from accelerometer
      _detectStep(_magnitude);

      notifyListeners();
    }, onError: (error) {
      debugPrint('Accelerometer error: $error');
    });

    // Start step counter (platform pedometer)
    _stepCounterSub = _listenToPedometer();

    // Duration timer
    _durationTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_startTime != null) {
        _durationSeconds = DateTime.now().difference(_startTime!).inSeconds;
        _updateCalculations();
        notifyListeners();
      }
    });

    notifyListeners();
  }

  StreamSubscription? _listenToPedometer() {
    // Use accelerometer-based step detection as primary
    // Platform pedometer may not be available on all devices/emulators
    return null;
  }

  void _detectStep(double currentMagnitude) {
    if (currentMagnitude > _stepThreshold && !_isPeakDetected) {
      _isPeakDetected = true;
      _accelerometerSteps++;
      _updateCalculations();
    } else if (currentMagnitude < _minThreshold) {
      _isPeakDetected = false;
    }
    _lastMagnitude = currentMagnitude;
  }

  void _updateCalculations() {
    final steps = stepCount;
    // Distance: average stride length = 0.75m
    _distance = (steps * 0.75) / 1000;

    // Calories: METs method
    // Walking ~3.5 METs, Running ~7 METs
    // Calories = METs × weight(kg) × duration(hours)
    final durationHours = _durationSeconds / 3600;
    final mets = _magnitude > 15 ? 7.0 : 3.5;
    _calories = mets * _userWeight * durationHours;

    // If very few steps and short duration, use step-based estimate
    if (_calories < 0.1 && steps > 0) {
      _calories = steps * 0.04; // ~0.04 kkal per step average
    }
  }

  void stopMonitoring() {
    _isMonitoring = false;
    _accelerometerSub?.cancel();
    _accelerometerSub = null;
    _stepCounterSub?.cancel();
    _stepCounterSub = null;
    _durationTimer?.cancel();
    _durationTimer = null;
    notifyListeners();
  }

  @override
  void dispose() {
    stopMonitoring();
    super.dispose();
  }
}
