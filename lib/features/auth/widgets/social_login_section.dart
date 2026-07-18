import 'package:flutter/material.dart';

import '../../../config/routes/app_routes.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 28),

        Row(
          children: [
            Expanded(child: Divider(color: Colors.white.withOpacity(.30))),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "OR",
                style: TextStyle(
                  color: Colors.white.withOpacity(.85),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Expanded(child: Divider(color: Colors.white.withOpacity(.30))),
          ],
        ),

        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          height: 55,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: BorderSide(color: Colors.white.withOpacity(.45)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Google Login will be added soon"),
                ),
              );
            },
            icon: const Icon(Icons.g_mobiledata, size: 34),
            label: const Text(
              "Continue with Google",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),

        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don't have an account?",
              style: TextStyle(color: Colors.white.withOpacity(.80)),
            ),

            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.register);
              },
              child: const Text(
                "Register",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        Text(
          "DevVault v2.0",
          style: TextStyle(color: Colors.white.withOpacity(.55), fontSize: 12),
        ),
      ],
    );
  }
}
