import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../config/routes/app_routes.dart';
import '../auth_controller.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscure = true;

  bool loading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  InputDecoration decoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white70),

      prefixIcon: Icon(
        icon,
        color: Colors.white,
      ),

      suffixIcon: suffix,

      filled: true,

      fillColor: Colors.white.withOpacity(.08),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(
          color: Colors.white.withOpacity(.25),
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Colors.white,
          width: 1.8,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(color: Colors.white),
          decoration: decoration(
            hint: "Email",
            icon: Icons.email_outlined,
          ),
        ),

        const SizedBox(height: 18),

        TextField(
          controller: passwordController,
          obscureText: obscure,
          style: const TextStyle(color: Colors.white),
          decoration: decoration(
            hint: "Password",
            icon: Icons.lock_outline,
            suffix: IconButton(
              onPressed: () {
                setState(() {
                  obscure = !obscure;
                });
              },
              icon: Icon(
                obscure
                    ? Icons.visibility
                    : Icons.visibility_off,
                color: Colors.white,
              ),
            ),
          ),
        ),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.forgotPassword,
              );
            },
            child: const Text(
              "Forgot Password?",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xff2563EB),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            onPressed: () async {

              if (loading) return;

              setState(() {
                loading = true;
              });

              final auth = Provider.of<AuthController>(
                context,
                listen: false,
              );

              bool success = await auth.login(
                emailController.text.trim(),
                passwordController.text.trim(),
              );

              if (!mounted) return;

              setState(() {
                loading = false;
              });

              if (success) {
                Navigator.pushReplacementNamed(
                  context,
                  AppRoutes.home,
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Email or Password is incorrect",
                    ),
                  ),
                );
              }
            },
            child: loading
                ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
              ),
            )
                : const Text(
              "LOGIN",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ),
        ),
      ],
    );
  }
}