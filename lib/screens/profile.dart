import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      const Color(0xFF020617),

      appBar: AppBar(

        elevation: 0,

        backgroundColor: Colors.transparent,

        titleSpacing: 10,

        title: Row(

          children: [

            Container(

              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(

                color:
                Colors.green.withOpacity(
                  0.15,
                ),

                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.person_rounded,
                color: Colors.green,
              ),
            ),

            const SizedBox(width: 12),

            Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  "Profile",

                  style:
                  GoogleFonts.poppins(

                    fontWeight:
                    FontWeight.w600,

                    fontSize: 18,
                  ),
                ),

                Text(
                  "Farmer Dashboard",

                  style:
                  GoogleFonts.poppins(

                    fontSize: 11,

                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            /// PROFILE CARD
            Container(

              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(

                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF22C55E),
                    Color(0xFF16A34A),
                  ],
                ),

                borderRadius:
                BorderRadius.circular(
                  30,
                ),

                boxShadow: [

                  BoxShadow(

                    color:
                    Colors.green
                        .withOpacity(
                      0.25,
                    ),

                    blurRadius: 30,

                    offset:
                    const Offset(0, 10),
                  ),
                ],
              ),

              child: Column(

                children: [

                  Container(

                    padding:
                    const EdgeInsets.all(
                      5,
                    ),

                    decoration: BoxDecoration(

                      shape: BoxShape.circle,

                      border: Border.all(
                        color: Colors.white24,
                        width: 2,
                      ),
                    ),

                    child: const CircleAvatar(

                      radius: 42,

                      backgroundColor:
                      Colors.white24,

                      child: Icon(
                        Icons.person_rounded,

                        color: Colors.white,

                        size: 48,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    "Sanghmitra",

                    style:
                    GoogleFonts.poppins(

                      color: Colors.white,

                      fontSize: 24,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Smart Agriculture Researcher",

                    style:
                    GoogleFonts.poppins(

                      color:
                      Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceAround,

                    children: [

                      profileStat(
                        title: "120",
                        subtitle: "Scans",
                      ),

                      profileStat(
                        title: "08",
                        subtitle: "Diseases",
                      ),

                      profileStat(
                        title: "92%",
                        subtitle: "Health",
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// ACCOUNT SECTION
            sectionTitle(
              "Account",
            ),

            const SizedBox(height: 16),

            profileTile(
              icon:
              Icons.person_outline_rounded,

              title:
              "Edit Profile",

              subtitle:
              "Update your information",
            ),

            const SizedBox(height: 14),

            profileTile(
              icon:
              Icons.location_on_outlined,

              title:
              "Farm Location",

              subtitle:
              "Lucknow, India",
            ),

            const SizedBox(height: 14),

            profileTile(
              icon:
              Icons.language_rounded,

              title:
              "Language",

              subtitle:
              "English / Hindi",
            ),

            const SizedBox(height: 30),

            /// AI SETTINGS
            sectionTitle(
              "AI & Preferences",
            ),

            const SizedBox(height: 16),

            profileTile(
              icon:
              Icons.smart_toy_rounded,

              title:
              "AI Assistant",

              subtitle:
              "Manage AI behavior",
            ),

            const SizedBox(height: 14),

            profileTile(
              icon:
              Icons.notifications_none_rounded,

              title:
              "Notifications",

              subtitle:
              "Weather & disease alerts",
            ),

            const SizedBox(height: 14),

            profileTile(
              icon:
              Icons.dark_mode_outlined,

              title:
              "Theme Mode",

              subtitle:
              "Dark / Light",
            ),

            const SizedBox(height: 30),

            /// APP INFO
            sectionTitle(
              "About App",
            ),

            const SizedBox(height: 16),

            profileTile(
              icon:
              Icons.info_outline_rounded,

              title:
              "App Version",

              subtitle:
              "v1.0.0",
            ),

            const SizedBox(height: 14),

            profileTile(
              icon:
              Icons.privacy_tip_outlined,

              title:
              "Privacy Policy",

              subtitle:
              "Data & AI privacy",
            ),

            const SizedBox(height: 14),

            profileTile(
              icon:
              Icons.help_outline_rounded,

              title:
              "Help & Support",

              subtitle:
              "FAQs & Contact",
            ),

            const SizedBox(height: 40),

            /// LOGOUT BUTTON
            Container(

              width: double.infinity,

              padding:
              const EdgeInsets.symmetric(
                vertical: 18,
              ),

              decoration: BoxDecoration(

                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFEF4444),
                    Color(0xFFDC2626),
                  ],
                ),

                borderRadius:
                BorderRadius.circular(
                  24,
                ),
              ),

              child: Row(

                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  const Icon(
                    Icons.logout_rounded,
                    color: Colors.white,
                  ),

                  const SizedBox(width: 10),

                  Text(
                    "Logout",

                    style:
                    GoogleFonts.poppins(

                      color: Colors.white,

                      fontWeight:
                      FontWeight.w600,

                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  /// SECTION TITLE
  Widget sectionTitle(
      String title,
      ) {

    return Align(

      alignment: Alignment.centerLeft,

      child: Text(
        title,

        style:
        GoogleFonts.poppins(

          color: Colors.white,

          fontSize: 20,

          fontWeight:
          FontWeight.w600,
        ),
      ),
    );
  }

  /// PROFILE TILE
  Widget profileTile({

    required IconData icon,
    required String title,
    required String subtitle,

  }) {

    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        gradient: const LinearGradient(
          colors: [
            Color(0xFF1E293B),
            Color(0xFF0F172A),
          ],
        ),

        borderRadius:
        BorderRadius.circular(24),
      ),

      child: Row(

        children: [

          Container(

            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(

              color:
              Colors.green.withOpacity(
                0.15,
              ),

              shape: BoxShape.circle,
            ),

            child: Icon(
              icon,
              color: Colors.green,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  title,

                  style:
                  GoogleFonts.poppins(

                    color: Colors.white,

                    fontWeight:
                    FontWeight.w600,

                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,

                  style:
                  GoogleFonts.poppins(

                    color: Colors.grey,

                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios_rounded,

            color: Colors.grey,

            size: 16,
          ),
        ],
      ),
    );
  }

  /// PROFILE STATS
  Widget profileStat({

    required String title,
    required String subtitle,

  }) {

    return Column(

      children: [

        Text(
          title,

          style:
          GoogleFonts.poppins(

            color: Colors.white,

            fontSize: 22,

            fontWeight:
            FontWeight.bold,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          subtitle,

          style:
          GoogleFonts.poppins(

            color: Colors.white70,

            fontSize: 12,
          ),
        ),
      ],
    );
  }
}