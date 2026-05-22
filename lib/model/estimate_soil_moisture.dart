double estimateSoilMoisture({

  required double humidity,
  required double rainChance,
  required double temperature,

}) {

  double moisture = 50;

  /// RAIN IMPACT
  moisture += rainChance * 0.25;

  /// HUMIDITY IMPACT
  moisture += humidity * 0.15;

  /// HEAT REDUCES MOISTURE
  moisture -= temperature * 0.35;

  return moisture.clamp(10, 100);
}