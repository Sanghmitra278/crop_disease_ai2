import 'package:flutter/material.dart';

/// ===========================================
/// CROP HEALTH SERVICE
/// ===========================================

class CropHealthService {
  /// CALCULATE CROP HEALTH SCORE
  static double calculateCropHealth({
    /// WEATHER
    required double humidity,
    required double temperature,
    required double rainChance,

    /// SOIL
    required double soilMoisture,

    /// DISEASE
    required double diseaseRisk,

    /// DETECTION
    required bool diseaseDetected,
  }) {
    double health = 100;

    /// =========================
    /// DISEASE IMPACT
    /// =========================

    if (diseaseDetected) {
      health -= 25;
    }

    /// DISEASE RISK
    health -= diseaseRisk * 20;

    /// =========================
    /// HUMIDITY ANALYSIS
    /// =========================

    if (humidity > 85) {
      /// VERY HIGH HUMIDITY
      health -= 12;
    } else if (humidity > 75) {
      health -= 6;
    } else if (humidity < 35) {
      /// TOO DRY
      health -= 10;
    }

    /// =========================
    /// TEMPERATURE ANALYSIS
    /// =========================

    if (temperature > 38) {
      /// EXTREME HEAT
      health -= 15;
    } else if (temperature > 32) {
      health -= 7;
    } else if (temperature < 10) {
      /// TOO COLD
      health -= 10;
    }

    /// =========================
    /// SOIL MOISTURE
    /// =========================

    if (soilMoisture < 30) {
      /// VERY DRY SOIL
      health -= 18;
    } else if (soilMoisture < 45) {
      health -= 8;
    } else if (soilMoisture > 90) {
      /// WATER LOGGING
      health -= 12;
    }

    /// =========================
    /// RAIN ANALYSIS
    /// =========================

    if (rainChance > 80) {
      health -= 10;
    } else if (rainChance > 60) {
      health -= 5;
    }

    /// FINAL LIMITS
    health = health.clamp(0, 100);

    return health;
  }

  /// ===========================================
  /// HEALTH STATUS
  /// ===========================================

  static String getHealthStatus(double health) {
    if (health >= 85) {
      return "Healthy";
    } else if (health >= 60) {
      return "Moderate Risk";
    } else {
      return "High Risk";
    }
  }

  /// ===========================================
  /// HEALTH COLOR
  /// ===========================================

  static Color getHealthColor(double health) {
    if (health >= 85) {
      return Colors.greenAccent;
    } else if (health >= 60) {
      return Colors.orangeAccent;
    } else {
      return Colors.redAccent;
    }
  }
}
