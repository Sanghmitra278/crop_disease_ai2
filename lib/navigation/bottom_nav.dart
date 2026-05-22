import 'package:flutter/material.dart';

import '../screens/home.dart';


class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() =>
      _BottomNavScreenState();
}

class _BottomNavScreenState
    extends State<BottomNavScreen> {

  int currentIndex = 0;

  final screens = [
    HomeScreen(),
    const Center(child: Text("Scan")),
    const Center(child: Text("AI")),
    const Center(child: Text("Monitor")),
    const Center(child: Text("Profile")),
  ];

  @override
  Widget build(BuildContext context) {

    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Scaffold(

      extendBody: true,

      body: screens[currentIndex],

      floatingActionButtonLocation:
      FloatingActionButtonLocation.centerDocked,

      floatingActionButton: Container(
        height: 75,
        width: 75,

        decoration: BoxDecoration(
          shape: BoxShape.circle,

          gradient: const LinearGradient(
            colors: [
              Color(0xFF16A34A),
              Color(0xFF22C55E),
            ],
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: FloatingActionButton(
          elevation: 0,
          backgroundColor: Colors.transparent,

          onPressed: () {
            setState(() {
              currentIndex = 1;
            });
          },

          child: const Icon(
            Icons.document_scanner_rounded,
            size: 34,
          ),
        ),
      ),

      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20),

        height: 75,

        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF111827)
              : Colors.white,

          borderRadius: BorderRadius.circular(30),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
            ),
          ],
        ),

        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.spaceAround,

          children: [

            navItem(
              icon: Icons.home_rounded,
              index: 0,
              label: "Home",
            ),

            navItem(
              icon: Icons.smart_toy_rounded,
              index: 2,
              label: "AI",
            ),

            const SizedBox(width: 40),

            navItem(
              icon: Icons.analytics_rounded,
              index: 3,
              label: "Stats",
            ),

            navItem(
              icon: Icons.person_rounded,
              index: 4,
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }

  Widget navItem({
    required IconData icon,
    required int index,
    required String label,
  }) {

    final isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          currentIndex = index;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 250,
        ),

        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: isSelected
              ? Colors.green.withOpacity(0.15)
              : Colors.transparent,

          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            Icon(
              icon,
              color: isSelected
                  ? Colors.green
                  : Colors.grey,
            ),

            const SizedBox(height: 4),

            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? Colors.green
                    : Colors.grey,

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