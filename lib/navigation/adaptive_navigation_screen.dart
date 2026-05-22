import 'package:crop_d_ai2/screens/scan.dart';
import 'package:flutter/material.dart';

import '../screens/analyics_screen.dart';
import '../screens/chatbot.dart';
import '../screens/home.dart';
import '../screens/profile.dart';

class AdaptiveNavigationScreen extends StatefulWidget {
  const AdaptiveNavigationScreen({super.key});

  @override
  State<AdaptiveNavigationScreen> createState() =>
      _AdaptiveNavigationScreenState();
}

class _AdaptiveNavigationScreenState extends State<AdaptiveNavigationScreen> {
  int currentIndex = 0;

  final screens = [
    HomeScreen(),
    ScanScreen(),
    const ChatbotScreen(),
    const AnalyticsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final isDesktop = MediaQuery.of(context).size.width > 700;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF020617) : Colors.white,

      /// SIDE NAVIGATION FOR LARGE SCREENS
      body: isDesktop
          ? Row(
              children: [
                NavigationRail(
                  backgroundColor: isDark
                      ? const Color(0xFF111827)
                      : Colors.white,
                  selectedIndex: currentIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  extended: true,
                  minExtendedWidth: 220,
                  selectedIconTheme: const IconThemeData(
                    color: Colors.green,
                    size: 28,
                  ),
                  selectedLabelTextStyle: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedIconTheme: IconThemeData(
                    color: isDark ? Colors.grey : Colors.black54,
                  ),

                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_rounded),
                      label: Text("Home"),
                    ),

                    NavigationRailDestination(
                      icon: Icon(Icons.document_scanner_rounded),
                      label: Text("Scan"),
                    ),

                    NavigationRailDestination(
                      icon: Icon(Icons.smart_toy_rounded),
                      label: Text("AI"),
                    ),

                    NavigationRailDestination(
                      icon: Icon(Icons.analytics_rounded),
                      label: Text("Stats"),
                    ),

                    NavigationRailDestination(
                      icon: Icon(Icons.person_rounded),
                      label: Text("Profile"),
                    ),
                  ],
                ),

                Expanded(
                  child: IndexedStack(index: currentIndex, children: screens),
                ),
              ],
            )
          /// BOTTOM NAVIGATION FOR MOBILE
          : Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 95),

                  child: IndexedStack(index: currentIndex, children: screens),
                ),

                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 20,

                  child: Container(
                    height: 78,

                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF111827) : Colors.white,

                      borderRadius: BorderRadius.circular(30),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),

                          blurRadius: 20,
                        ),
                      ],
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,

                      children: [
                        navItem(
                          icon: Icons.home_rounded,
                          label: "Home",
                          index: 0,
                        ),

                        navItem(
                          icon: Icons.document_scanner_rounded,
                          label: "Scan",
                          index: 1,
                        ),

                        navItem(
                          icon: Icons.smart_toy_rounded,
                          label: "AI",
                          index: 2,
                        ),

                        navItem(
                          icon: Icons.analytics_rounded,
                          label: "Stats",
                          index: 3,
                        ),

                        navItem(
                          icon: Icons.person_rounded,
                          label: "Profile",
                          index: 4,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),

        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green.withOpacity(0.15)
              : Colors.transparent,

          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Icon(icon, color: isSelected ? Colors.green : Colors.grey),

            const SizedBox(height: 4),

            Text(
              label,

              style: TextStyle(
                color: isSelected ? Colors.green : Colors.grey,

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
