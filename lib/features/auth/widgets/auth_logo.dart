import 'package:flutter/material.dart';

class AuthLogo extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthLogo({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Hero(
          tag: "devvault_logo",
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

        Text(
          title,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white.withOpacity(.85), fontSize: 16),
        ),

        const SizedBox(height: 35),
      ],
    );
  }
}
