import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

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
              const SizedBox(height: 40),

              Text(
                "Create Account 🌱",

                style: GoogleFonts.poppins(
                  color: Colors.white,

                  fontSize: 28,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Join the future of smart farming",

                style: GoogleFonts.poppins(color: Colors.grey),
              ),

              const SizedBox(height: 40),

              buildField(
                controller: nameController,

                hint: "Full Name",

                icon: Icons.person_outline,
              ),

              const SizedBox(height: 20),

              buildField(
                controller: emailController,

                hint: "Email Address",

                icon: Icons.email_outlined,
              ),

              const SizedBox(height: 20),

              buildField(
                controller: passwordController,

                hint: "Password",

                icon: Icons.lock_outline,

                isPassword: true,
              ),

              const SizedBox(height: 20),

              buildField(
                controller: confirmPasswordController,

                hint: "Confirm Password",

                icon: Icons.lock_outline,

                isPassword: true,
              ),

              const SizedBox(height: 30),

              GestureDetector(
                onTap: () async {
                  setState(() {
                    isLoading = true;
                  });

                  await Future.delayed(const Duration(seconds: 2));

                  setState(() {
                    isLoading = false;
                  });

                  Navigator.pop(context);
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
                            "Register",

                            style: GoogleFonts.poppins(
                              color: Colors.white,

                              fontSize: 16,

                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text(
                    "Already have account?",

                    style: GoogleFonts.poppins(color: Colors.grey),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    child: Text(
                      "Login",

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

  Widget buildField({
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
