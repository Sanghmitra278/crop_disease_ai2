/// LOGIN SCREEN

import 'package:crop_d_ai2/screens/auth/register_Screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../navigation/adaptive_navigation_screen.dart';
import '../home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool isPasswordHidden = true;

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            children: [
              const SizedBox(height: 50),

              /// LOGO
              Container(
                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.15),

                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.eco_rounded,
                  size: 60,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "Welcome Back 👋",

                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Login to continue smarter farming",

                textAlign: TextAlign.center,

                style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
              ),

              const SizedBox(height: 45),

              /// EMAIL
              buildTextField(
                controller: emailController,

                hint: "Email Address",

                icon: Icons.email_outlined,
              ),

              const SizedBox(height: 20),

              /// PASSWORD
              buildTextField(
                controller: passwordController,

                hint: "Password",

                icon: Icons.lock_outline,

                isPassword: true,
              ),

              const SizedBox(height: 15),

              Align(
                alignment: Alignment.centerRight,

                child: Text(
                  "Forgot Password?",

                  style: GoogleFonts.poppins(
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// LOGIN BUTTON
              GestureDetector(
                onTap: () async {
                  setState(() {
                    isLoading = true;
                  });

                  await Future.delayed(const Duration(seconds: 2));

                  setState(() {
                    isLoading = false;
                  });

                  Navigator.pushReplacement(
                    context,

                    MaterialPageRoute(
                      builder: (_) => const AdaptiveNavigationScreen(),
                    ),
                  );
                },

                child: Container(
                  width: double.infinity,

                  padding: const EdgeInsets.symmetric(vertical: 18),

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                    ),

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Center(
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            "Login",

                            style: GoogleFonts.poppins(
                              color: Colors.white,

                              fontSize: 16,

                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// GOOGLE BUTTON
              Container(
                width: double.infinity,

                padding: const EdgeInsets.symmetric(vertical: 16),

                decoration: BoxDecoration(
                  color: const Color(0xFF111827),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Image.network(
                      "https://cdn-icons-png.flaticon.com/512/2991/2991148.png",

                      height: 24,
                    ),

                    const SizedBox(width: 12),

                    Text(
                      "Continue with Google",

                      style: GoogleFonts.poppins(
                        color: Colors.white,

                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              /// REGISTER
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(
                    "Don't have account?",

                    style: GoogleFonts.poppins(color: Colors.grey),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => const RegisterScreen(),
                        ),
                      );
                    },

                    child: Text(
                      "Register",

                      style: GoogleFonts.poppins(
                        color: Colors.green,

                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,

    required String hint,

    required IconData icon,

    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111827),

        borderRadius: BorderRadius.circular(20),
      ),

      child: TextField(
        controller: controller,

        obscureText: isPassword ? isPasswordHidden : false,

        style: GoogleFonts.poppins(color: Colors.white),

        decoration: InputDecoration(
          hintText: hint,

          hintStyle: GoogleFonts.poppins(color: Colors.grey),

          prefixIcon: Icon(icon, color: Colors.grey),

          suffixIcon: isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      isPasswordHidden = !isPasswordHidden;
                    });
                  },

                  icon: Icon(
                    isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 20),
        ),
      ),
    );
  }
}
