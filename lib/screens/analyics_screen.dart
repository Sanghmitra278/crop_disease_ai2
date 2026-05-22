import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  /// FILTERS
  String selectedCrop = "Tomato";

  String selectedTime = "Weekly";

  String selectedCategory = "Overview";

  /// DROPDOWN DATA
  final List<String> crops = ["Tomato", "Potato", "Rice", "Wheat"];

  final List<String> times = ["Weekly", "Monthly", "Yearly"];

  final List<String> categories = [
    "Overview",
    "Disease",
    "Weather",
    "Soil",
    "Yield",
  ];

  /// DYNAMIC ANALYTICS
  double cropHealth = 0.92;
  double humidity = 74;
  double soilMoisture = 65;

  double diseaseRisk = 0.32;

  double rainChance = 48;

  String aiInsight = "";

  List<Map<String, dynamic>> stats = [];

  List<Map<String, dynamic>> diseaseData = [];

  /// CALCULATE CROP HEALTH SCORE

  double calculateCropHealth({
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
    /// INITIAL HEALTH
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
      /// MODERATE HIGH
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

    /// =========================
    /// FINAL LIMITS
    /// =========================

    health = health.clamp(0, 100);

    return health;
  }

  String getHealthStatus(double health) {
    if (health >= 85) {
      return "Healthy";
    } else if (health >= 60) {
      return "Moderate Risk";
    } else {
      return "High Risk";
    }
  }

  @override
  void initState() {
    super.initState();

    generateAnalytics();
  }

  /// GENERATE DYNAMIC ANALYTICS
  void generateAnalytics() {
    if (selectedCategory == "Overview") {
      cropHealth = 0.92;

      humidity = 74;

      soilMoisture = 65;

      diseaseRisk = 0.32;

      rainChance = 48;

      stats = [
        {
          "title": "120",
          "subtitle": "Total Scans",

          "icon": Icons.document_scanner,
        },

        {"title": "08", "subtitle": "Diseases Found", "icon": Icons.bug_report},

        {"title": "74%", "subtitle": "Humidity", "icon": Icons.cloud},

        {"title": "65%", "subtitle": "Soil Moisture", "icon": Icons.water_drop},
      ];

      diseaseData = [
        {"name": "Early Blight", "percent": 0.86, "color": Colors.redAccent},

        {
          "name": "Powdery Mildew",

          "percent": 0.64,

          "color": Colors.orangeAccent,
        },

        {"name": "Healthy", "percent": 0.95, "color": Colors.greenAccent},
      ];

      aiInsight =
          "Humidity levels are increasing this week. Tomato crops may become vulnerable to fungal infections. Reduce excess watering and inspect lower leaves regularly.";
    } else if (selectedCategory == "Disease") {
      cropHealth = 0.78;

      humidity = 82;

      soilMoisture = 70;

      diseaseRisk = 0.72;

      rainChance = 58;

      stats = [
        {
          "title": "16",
          "subtitle": "Detected Cases",

          "icon": Icons.warning_amber,
        },

        {"title": "05", "subtitle": "High Risk", "icon": Icons.error_outline},

        {"title": "89%", "subtitle": "AI Accuracy", "icon": Icons.analytics},

        {
          "title": "12",
          "subtitle": "Recommendations",

          "icon": Icons.health_and_safety,
        },
      ];

      diseaseData = [
        {"name": "Leaf Spot", "percent": 0.72, "color": Colors.redAccent},

        {"name": "Rust Disease", "percent": 0.55, "color": Colors.orangeAccent},
      ];

      aiInsight =
          "High moisture and warm temperature may accelerate fungal disease spread. Apply preventive fungicide within 48 hours.";
    } else if (selectedCategory == "Weather") {
      cropHealth = 0.88;

      humidity = 74;

      soilMoisture = 60;

      diseaseRisk = 0.24;

      rainChance = 48;

      stats = [
        {"title": "31°C", "subtitle": "Temperature", "icon": Icons.sunny},

        {"title": "74%", "subtitle": "Humidity", "icon": Icons.cloud},

        {"title": "12 km/h", "subtitle": "Wind Speed", "icon": Icons.air},

        {"title": "48%", "subtitle": "Rain Chance", "icon": Icons.thunderstorm},
      ];

      diseaseData = [];

      aiInsight =
          "Weather conditions are favorable for rapid crop growth. Rainfall probability is moderate, so avoid unnecessary irrigation.";
    } else if (selectedCategory == "Soil") {
      cropHealth = 0.84;

      humidity = 64;

      soilMoisture = 72;

      diseaseRisk = 0.18;

      rainChance = 22;

      stats = [
        {"title": "6.8", "subtitle": "Soil pH", "icon": Icons.science},

        {"title": "72%", "subtitle": "Moisture", "icon": Icons.water_drop},

        {"title": "High", "subtitle": "Nitrogen", "icon": Icons.eco},

        {"title": "Good", "subtitle": "Fertility", "icon": Icons.grass},
      ];

      diseaseData = [];

      aiInsight =
          "Soil moisture and nutrient balance are healthy. Current conditions support strong root growth.";
    } else {
      cropHealth = 0.95;

      humidity = 60;

      soilMoisture = 68;

      diseaseRisk = 0.12;

      rainChance = 18;

      stats = [
        {
          "title": "2.4T",
          "subtitle": "Expected Yield",

          "icon": Icons.agriculture,
        },

        {"title": "91%", "subtitle": "Growth Rate", "icon": Icons.trending_up},

        {"title": "Low", "subtitle": "Risk Factor", "icon": Icons.shield},

        {
          "title": "Excellent",
          "subtitle": "AI Score",

          "icon": Icons.auto_awesome,
        },
      ];

      diseaseData = [];

      aiInsight =
          "Yield prediction is excellent under current seasonal conditions. Maintain irrigation consistency for optimal harvest.";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        "Farm Analytics",

                        style: GoogleFonts.poppins(
                          color: Colors.white,

                          fontSize: 30,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "Smart crop intelligence",

                        style: GoogleFonts.poppins(color: Colors.white54),
                      ),
                    ],
                  ),

                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.15),

                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.analytics,

                      color: Colors.green,

                      size: 30,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// HERO CARD
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                  ),

                  borderRadius: BorderRadius.circular(32),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Overall Crop Health",

                              style: GoogleFonts.poppins(color: Colors.white70),
                            ),

                            const SizedBox(height: 10),
                            Text(
                              "${cropHealth.toInt()}%",

                              style: GoogleFonts.poppins(
                                color: Colors.white,

                                fontSize: 42,

                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              getHealthStatus(cropHealth),

                              style: GoogleFonts.poppins(
                                color: Colors.white70,
                              ),
                            ),
                            // Text(
                            //   "${(cropHealth * 100).toInt()}%",
                            //
                            //   style: GoogleFonts.poppins(
                            //     color: Colors.white,
                            //
                            //     fontSize: 42,
                            //
                            //     fontWeight: FontWeight.bold,
                            //   ),
                            // ),
                          ],
                        ),

                        Container(
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.15),

                            shape: BoxShape.circle,
                          ),

                          child: const Icon(
                            Icons.eco,

                            color: Colors.white,

                            size: 36,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),

                      child: LinearProgressIndicator(
                        value: cropHealth,

                        minHeight: 12,

                        backgroundColor: Colors.white24,

                        valueColor: const AlwaysStoppedAnimation(Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              /// FILTERS
              Row(
                children: [
                  Expanded(
                    child: buildDropdown(selectedCrop, crops, (value) {
                      selectedCrop = value!;

                      generateAnalytics();
                    }),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: buildDropdown(selectedTime, times, (value) {
                      selectedTime = value!;

                      generateAnalytics();
                    }),
                  ),
                ],
              ),

              const SizedBox(height: 26),

              /// CATEGORY CHIPS
              SizedBox(
                height: 46,

                child: ListView.separated(
                  scrollDirection: Axis.horizontal,

                  itemBuilder: (_, index) {
                    final category = categories[index];

                    final selected = selectedCategory == category;

                    return GestureDetector(
                      onTap: () {
                        selectedCategory = category;

                        generateAnalytics();
                      },

                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),

                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,

                          vertical: 12,
                        ),

                        decoration: BoxDecoration(
                          gradient: selected
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFF22C55E),

                                    Color(0xFF16A34A),
                                  ],
                                )
                              : null,

                          color: selected ? null : const Color(0xFF111827),

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Text(
                          category,

                          style: GoogleFonts.poppins(
                            color: Colors.white,

                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },

                  separatorBuilder: (_, __) => const SizedBox(width: 12),

                  itemCount: categories.length,
                ),
              ),

              const SizedBox(height: 32),

              /// QUICK STATS
              Text(
                "Quick Statistics",

                style: GoogleFonts.poppins(
                  color: Colors.white,

                  fontSize: 20,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              GridView.builder(
                itemCount: stats.length,

                shrinkWrap: true,

                physics: const NeverScrollableScrollPhysics(),

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,

                  crossAxisSpacing: 16,

                  mainAxisSpacing: 16,

                  childAspectRatio: 1.05,
                ),

                itemBuilder: (_, index) {
                  final item = stats[index];

                  return buildStatCard(
                    icon: item['icon'],

                    title: item['title'],

                    subtitle: item['subtitle'],
                  );
                },
              ),

              const SizedBox(height: 34),

              /// CHART
              Text(
                "Health Trends",

                style: GoogleFonts.poppins(
                  color: Colors.white,

                  fontSize: 20,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                height: 280,

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xFF111827),

                  borderRadius: BorderRadius.circular(28),
                ),

                child: LineChart(
                  LineChartData(
                    gridData: const FlGridData(show: false),

                    titlesData: const FlTitlesData(show: false),

                    borderData: FlBorderData(show: false),

                    lineBarsData: [
                      LineChartBarData(
                        spots: [
                          FlSpot(0, 2),
                          FlSpot(1, 3),
                          FlSpot(2, 2.5),
                          FlSpot(3, 4),
                          FlSpot(4, 3.5),
                          FlSpot(5, 5),
                        ],

                        isCurved: true,

                        barWidth: 4,

                        color: Colors.greenAccent,

                        belowBarData: BarAreaData(
                          show: true,

                          color: Colors.greenAccent.withOpacity(0.15),
                        ),

                        dotData: const FlDotData(show: false),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 34),

              /// DISEASE DETECTION
              if (diseaseData.isNotEmpty) ...[
                Text(
                  "Disease Detection",

                  style: GoogleFonts.poppins(
                    color: Colors.white,

                    fontSize: 20,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ...diseaseData.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),

                    child: buildDiseaseCard(
                      disease: item['name'],

                      percentage: "${(item['percent'] * 100).toInt()}%",

                      color: item['color'],
                    ),
                  );
                }),
              ],

              const SizedBox(height: 34),

              /// AI INSIGHTS
              Container(
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                  ),

                  borderRadius: BorderRadius.circular(28),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.15),

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.auto_awesome,

                        color: Colors.green,
                      ),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "AI Recommendation",

                            style: GoogleFonts.poppins(
                              color: Colors.white,

                              fontSize: 18,

                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            aiInsight,

                            style: GoogleFonts.poppins(
                              color: Colors.white70,

                              height: 1.7,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  /// DROPDOWN
  Widget buildDropdown(
    String value,

    List<String> items,

    Function(String?) onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18),

      decoration: BoxDecoration(
        color: const Color(0xFF111827),

        borderRadius: BorderRadius.circular(20),
      ),

      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,

          isExpanded: true,

          dropdownColor: const Color(0xFF111827),

          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),

          style: GoogleFonts.poppins(color: Colors.white),

          items: items.map((item) {
            return DropdownMenuItem(value: item, child: Text(item));
          }).toList(),

          onChanged: onChanged,
        ),
      ),
    );
  }

  /// STAT CARD
  Widget buildStatCard({
    required IconData icon,

    required String title,

    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
        ),

        borderRadius: BorderRadius.circular(28),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.12),

              shape: BoxShape.circle,
            ),

            child: Icon(icon, color: Colors.greenAccent),
          ),

          const Spacer(),

          Text(
            title,

            style: GoogleFonts.poppins(
              color: Colors.white,

              fontSize: 28,

              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(subtitle, style: GoogleFonts.poppins(color: Colors.white54)),
        ],
      ),
    );
  }

  /// DISEASE CARD
  Widget buildDiseaseCard({
    required String disease,

    required String percentage,

    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF111827),

        borderRadius: BorderRadius.circular(22),
      ),

      child: Row(
        children: [
          Container(
            width: 14,

            height: 14,

            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              disease,

              style: GoogleFonts.poppins(
                color: Colors.white,

                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Text(
            percentage,

            style: GoogleFonts.poppins(
              color: color,

              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
