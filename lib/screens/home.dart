import 'package:crop_d_ai2/screens/video_player_screen.dart';
import 'package:crop_d_ai2/services/ai_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../core/theme/theme_provider.dart';
import '../services/crop_health_service.dart';
import '../services/weather_service.dart';
import '../services/youtube_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double humidity = 0;

  double temperature = 0;

  double rainChance = 0;

  String weatherCondition = "";
  double cropHealth = 0;

  double soilMoisture = 65;

  double diseaseRisk = 0.32;

  String selectedCrop = "Tomato";

  String aiInsight = "";

  bool diseaseDetected = false;
  int currentIndex = 0;
  bool isLoading = true;
  final WeatherService weatherService = WeatherService();

  Map<String, dynamic>? weatherData;

  final YouTubeService youtubeService = YouTubeService();
  final AIService aiService = AIService();

  List videos = [];

  @override
  void initState() {
    super.initState();

    loadVideos();
  }

  Future<void> loadVideos() async {
    final data = await youtubeService.fetchVideos();

    setState(() {
      videos = data;
    });
  }

  // Future<void> loadWeather() async {
  //   try {
  //     final data = await weatherService.fetchWeather();
  //
  //     print(data);
  //
  //     setState(() {
  //       weatherData = data;
  //
  //       isLoading = false;
  //     });
  //   } catch (e) {
  //     print(e);
  //
  //     setState(() {
  //       isLoading = false;
  //     });
  //   }
  // }

  String generateWeatherInsight() {
    if (humidity > 80) {
      return "High humidity may increase fungal infection risk. Avoid excess watering and inspect leaves regularly.";
    }

    if (temperature > 35) {
      return "High temperature may stress crops. Increase irrigation during afternoon hours.";
    }

    if (rainChance > 70) {
      return "Heavy rainfall chances detected. Improve drainage around crops.";
    }

    return "Weather conditions are favorable for healthy crop growth this week.";
  }

  Future<void> loadAnalytics() async {
    try {
      final data = await weatherService.fetchWeather();

      weatherData = data;

      /// WEATHER VALUES
      humidity = data['current']['humidity'].toDouble();

      temperature = data['current']['temp_c'].toDouble();

      rainChance =
          data['forecast']['forecastday'][0]['day']['daily_chance_of_rain']
              .toDouble();

      weatherCondition = data['current']['condition']['text'];

      /// CROP HEALTH
      var cropHealth = CropHealthService.calculateCropHealth(
        humidity: humidity,

        temperature: temperature,

        rainChance: rainChance,

        soilMoisture: soilMoisture,

        diseaseRisk: diseaseRisk,

        diseaseDetected: diseaseDetected,
      );

      /// AI INSIGHT
      aiInsight = generateWeatherInsight();

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      print(e);

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> generateAIRecommendation() async {
    final prompt =
        """
      
      You are an agriculture AI expert.
      
      Crop: $selectedCrop

      Weather Conditions:
      Temperature: $temperature C
      Humidity: $humidity%
      Rain Chance: $rainChance%
      Condition: $weatherCondition
      
      Crop Health:
      ${cropHealth.toInt()}%
      
      Generate:
      1. Disease Risk
      2. Irrigation Advice
      3. Prevention Tip
      
      Keep it practical and farmer-friendly.
      
      """;

    final response = await aiService.askAI(prompt);
    setState(() {
      aiInsight = response;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final current = weatherData?['current'];

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TOP BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello Sanghmitra 👋",
                        style: GoogleFonts.poppins(
                          color: isDark ? Colors.white : Colors.black,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        "Monitor your crops smartly",
                        style: GoogleFonts.poppins(
                          color: isDark ? Colors.white54 : Colors.black54,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Column(
                    children: [
                      /// THEME TOGGLE BUTTON
                      GestureDetector(
                        onTap: () {
                          Provider.of<ThemeProvider>(
                            context,
                            listen: false,
                          ).toggleTheme();
                        },

                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),

                          padding: const EdgeInsets.all(14),

                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white.withOpacity(0.08)
                                : Colors.black.withOpacity(0.05),

                            borderRadius: BorderRadius.circular(18),
                          ),

                          child: Icon(
                            isDark
                                ? Icons.light_mode_rounded
                                : Icons.dark_mode_rounded,

                            color: isDark ? Colors.white : Colors.black,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      /// NOTIFICATION BUTTON
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withOpacity(0.08)
                              : Colors.black.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Icon(
                          Icons.notifications_none_rounded,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// MAIN HEALTH CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF16A34A), Color(0xFF22C55E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Crop Health",
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 18,
                          ),
                        ),

                        Icon(
                          Icons.eco_rounded,
                          color: isDark ? Colors.white : Colors.black,
                          size: 35,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "${cropHealth.toInt()}%",

                      style: GoogleFonts.poppins(
                        color: isDark ? Colors.white : Colors.black,

                        fontSize: 52,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        Container(
                          width: 12,

                          height: 12,

                          decoration: BoxDecoration(
                            color: CropHealthService.getHealthColor(cropHealth),

                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Text(
                          CropHealthService.getHealthStatus(cropHealth),

                          style: GoogleFonts.poppins(
                            color: isDark ? Colors.white70 : Colors.black54,

                            fontSize: 16,

                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: 0.92,
                        minHeight: 10,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation(Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  image: const DecorationImage(
                    image: AssetImage("assets/images/farm.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),

                child: Container(
                  padding: const EdgeInsets.all(24),

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),

                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,

                      colors: [
                        Colors.black.withOpacity(0.75),
                        Colors.transparent,
                      ],
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    mainAxisAlignment: MainAxisAlignment.end,

                    children: [
                      Text(
                        "AI Smart Farming",
                        style: GoogleFonts.poppins(
                          color: isDark ? Colors.white : Colors.black,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "Real-time crop monitoring and disease prediction",
                        style: GoogleFonts.poppins(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),

              /// WEATHER CARD
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.wb_sunny_rounded,
                        color: Colors.orange,
                        size: 35,
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Today's Weather",
                            style: GoogleFonts.poppins(
                              color: isDark ? Colors.white : Colors.black,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                getWeatherIcon(
                                  weatherData?['current']?['condition']?['text'] ??
                                      "",
                                ),

                                color: Colors.orange,
                                size: 20,
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: Text(
                                  current == null
                                      ? "Loading weather..."
                                      : "${current['temp_c']}°C • "
                                            "Humidity ${current['humidity']}%",

                                  style: GoogleFonts.poppins(
                                    color: isDark
                                        ? Colors.white54
                                        : Colors.black54,

                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Text(
                      weatherData?['current']?['condition']?['text']
                              ?.toString() ??
                          "Unknown",
                      style: GoogleFonts.poppins(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              Text(
                "Learning Videos",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              //Video Card
              SizedBox(
                height: 270,

                child: ListView.builder(
                  scrollDirection: Axis.horizontal,

                  itemCount: videos.length,

                  itemBuilder: (context, index) {
                    final video = videos[index];

                    final snippet = video['snippet'];

                    final thumbnail = snippet['thumbnails']['high']['url'];
                    return GestureDetector(
                      onTap: () {
                        onTap:
                        () {
                          final videoId = video['id']['videoId'];

                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (_) =>
                                  VideoPlayerScreen(videoId: videoId),
                            ),
                          );
                        };
                      },
                      child: Container(
                        width: 300,
                        margin: const EdgeInsets.only(right: 18),
                        decoration: BoxDecoration(
                          color: const Color(0xFF111827),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.12),
                              blurRadius: 14,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// THUMBNAIL SECTION
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(24),

                                topRight: Radius.circular(24),
                              ),

                              child: Stack(
                                children: [
                                  /// IMAGE
                                  Image.network(
                                    thumbnail,

                                    height: 160,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        height: 160,
                                        color: const Color(0xFF1E293B),
                                        child: const Center(
                                          child: Icon(
                                            Icons.image_not_supported,
                                            color: Colors.grey,
                                            size: 40,
                                          ),
                                        ),
                                      );
                                    },
                                  ),

                                  /// DARK OVERLAY
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,

                                          end: Alignment.bottomCenter,

                                          colors: [
                                            Colors.transparent,

                                            Colors.black.withOpacity(0.30),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                  /// PLAY BUTTON
                                  Positioned(
                                    right: 12,
                                    bottom: 12,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),

                                      decoration: BoxDecoration(
                                        color: Colors.black87,

                                        borderRadius: BorderRadius.circular(14),
                                      ),

                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.play_arrow_rounded,

                                            color: Colors.white,

                                            size: 18,
                                          ),

                                          const SizedBox(width: 4),

                                          Text(
                                            "Watch",

                                            style: GoogleFonts.poppins(
                                              color: Colors.white,

                                              fontSize: 11,

                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            /// TEXT SECTION
                            Padding(
                              padding: const EdgeInsets.all(14),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  /// VIDEO TITLE
                                  Text(
                                    snippet['title'],

                                    maxLines: 2,

                                    overflow: TextOverflow.ellipsis,

                                    style: GoogleFonts.poppins(
                                      color: Colors.white,

                                      fontWeight: FontWeight.w600,

                                      fontSize: 15,
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  /// CHANNEL NAME
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 12,

                                        backgroundColor: Colors.green
                                            .withOpacity(0.15),

                                        child: const Icon(
                                          Icons.smart_display,

                                          color: Colors.green,

                                          size: 14,
                                        ),
                                      ),

                                      const SizedBox(width: 8),

                                      Expanded(
                                        child: Text(
                                          snippet['channelTitle'],

                                          maxLines: 1,

                                          overflow: TextOverflow.ellipsis,

                                          style: GoogleFonts.poppins(
                                            color: Colors.grey,

                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 30),

              /// SECTION TITLE
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Quick Analytics",
                    style: GoogleFonts.poppins(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // Text(
                  //   "See All",
                  //   style: GoogleFonts.poppins(color: Colors.greenAccent),
                  // ),
                ],
              ),

              const SizedBox(height: 20),

              /// ANALYTICS GRID
              GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 2,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: 1.1,

                children: [
                  analyticsCard(
                    icon: Icons.document_scanner_rounded,
                    title: "Total Scans",
                    value: "120",
                    color: Colors.blue,
                    context: context,
                  ),

                  analyticsCard(
                    icon: Icons.bug_report_rounded,
                    title: "Diseases",
                    value: "08",
                    color: Colors.redAccent,
                    context: context,
                  ),

                  analyticsCard(
                    icon: Icons.grass_rounded,
                    title: "Healthy Crops",
                    value: "92%",
                    color: Colors.green,
                    context: context,
                  ),

                  analyticsCard(
                    icon: Icons.warning_amber_rounded,
                    title: "Alerts",
                    value: "03",
                    color: Colors.orange,
                    context: context,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// AI SUGGESTION CARD
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  color: const Color(0xFF111827),
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.smart_toy_rounded,
                        color: Colors.greenAccent,
                        size: 35,
                      ),
                    ),
                    const SizedBox(width: 18),
                    // Expanded(
                    //   child: Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       Text(
                    //         "AI Recommendation",
                    //         style: GoogleFonts.poppins(
                    //           color: isDark ? Colors.white : Colors.black,
                    //           fontSize: 18,
                    //           fontWeight: FontWeight.bold,
                    //         ),
                    //       ),
                    //
                    //       const SizedBox(height: 8),
                    //
                    //       Text(
                    //         aiInsight,
                    //         style: GoogleFonts.poppins(
                    //           color: Colors.white60,
                    //           height: 1.5,
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  IconData getWeatherIcon(String condition) {
    condition = condition.toLowerCase();

    if (condition.contains("sun")) {
      return Icons.wb_sunny_rounded;
    }

    if (condition.contains("cloud")) {
      return Icons.cloud_rounded;
    }

    if (condition.contains("rain")) {
      return Icons.water_drop_rounded;
    }

    if (condition.contains("storm")) {
      return Icons.thunderstorm_rounded;
    }

    return Icons.wb_cloudy_rounded;
  }

  Widget analyticsCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,

        borderRadius: BorderRadius.circular(30),

        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color),
          ),

          const Spacer(),

          Text(
            value,
            style: GoogleFonts.poppins(
              color: isDark ? Colors.white : Colors.black,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(title, style: GoogleFonts.poppins(color: Colors.white60)),
        ],
      ),
    );
  }

  Widget navItem({
    required IconData icon,
    required String label,
    required bool isDark,
    required int index,
  }) {
    final isActive = currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });

        print("Clicked: $label");
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),

        decoration: BoxDecoration(
          color: isActive ? Colors.green.withOpacity(0.15) : Colors.transparent,

          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Icon(icon, color: isActive ? Colors.green : Colors.grey),

            const SizedBox(height: 4),

            Text(
              label,

              style: GoogleFonts.poppins(
                color: isActive ? Colors.green : Colors.grey,

                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
