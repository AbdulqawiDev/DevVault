import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Hero(
          tag: "logo",
          child: Container(
            width: 110,
            height: 110,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.15),
                  blurRadius: 25,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Image.asset(
                "assets/images/splash_logo.png",
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),

        const SizedBox(height: 25),

        const Text(
          "Welcome Back",
          style: TextStyle(
            fontSize: 30,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          "Sign in to continue using DevVault",
          style: TextStyle(color: Colors.white.withOpacity(.85), fontSize: 16),
        ),

        const SizedBox(height: 40),
      ],
    );
  }
}
