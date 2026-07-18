import 'package:flutter/material.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

import 'widgets/auth_logo.dart';
import 'package:provider/provider.dart';

import 'auth_controller.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

            colors: [Color(0xff2563EB), Color(0xff1E40AF), Color(0xff0F172A)],
          ),
        ),

        child: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: -80,

                left: -60,

                child: Container(
                  width: 220,

                  height: 220,

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.08),

                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Positioned(
                right: -70,

                bottom: -70,

                child: Container(
                  width: 250,

                  height: 250,

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.05),

                    shape: BoxShape.circle,
                  ),
                ),
              ),

              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),

                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 430),

                    child: Container(
                      padding: const EdgeInsets.all(28),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.12),

                        borderRadius: BorderRadius.circular(30),

                        border: Border.all(
                          color: Colors.white.withOpacity(.20),
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.18),

                            blurRadius: 30,

                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
                          const AuthLogo(
                            title: "Reset Password",

                            subtitle: "We'll send you a password reset email",
                          ),

                          CustomTextField(
                            hint: "Email",

                            icon: Icons.email,

                            controller: emailController,
                          ),

                          const SizedBox(height: 30),

                          CustomButton(
                            text: "Send Reset Link",

                            onPressed: () async {
                              final auth = Provider.of<AuthController>(
                                context,
                                listen: false,
                              );

                              bool success = await auth.resetPassword(
                                emailController.text.trim(),
                              );

                              if (success) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Password reset link sent to your email",
                                    ),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Failed to send reset link"),
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
