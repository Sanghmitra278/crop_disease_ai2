import 'package:flutter/material.dart';

import 'chatbot.dart';
import 'home.dart';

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

    const Center(
      child: Text("Scan Screen"),
    ),

    const ChatbotScreen(),

    const Center(
      child: Text("Analytics Screen"),
    ),

    const Center(
      child: Text("Profile Screen"),
    ),
  ];

  @override
  Widget build(BuildContext context) {

    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Scaffold(

      extendBody: true,

      /// SCREEN SWITCHING
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),

      bottomNavigationBar: Container(

        margin: const EdgeInsets.all(20),

        height: 75,

        decoration: BoxDecoration(

          color:
          isDark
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
              label: "Home",
              index: 0,
            ),

            navItem(
              icon:
              Icons.document_scanner_rounded,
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
    );
  }

  Widget navItem({

    required IconData icon,
    required String label,
    required int index,

  }) {

    final isSelected =
        currentIndex == index;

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

          color:
          isSelected
              ? Colors.green.withOpacity(0.15)
              : Colors.transparent,

          borderRadius: BorderRadius.circular(20),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            Icon(
              icon,

              color:
              isSelected
                  ? Colors.green
                  : Colors.grey,
            ),

            const SizedBox(height: 4),

            Text(
              label,

              style: TextStyle(

                color:
                isSelected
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