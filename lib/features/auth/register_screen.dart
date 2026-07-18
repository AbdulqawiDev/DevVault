import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../config/routes/app_routes.dart';

import 'auth_controller.dart';
import 'widgets/auth_logo.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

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
                            title: "Create Account",
                            subtitle: "Join DevVault and manage your projects",
                          ),

                          CustomTextField(
                            hint: "Full Name",
                            icon: Icons.person,
                            controller: nameController,
                          ),

                          const SizedBox(height: 20),

                          CustomTextField(
                            hint: "Email",
                            icon: Icons.email,
                            controller: emailController,
                          ),

                          const SizedBox(height: 20),

                          CustomTextField(
                            hint: "Password",
                            icon: Icons.lock,
                            controller: passwordController,
                            obscureText: true,
                          ),

                          const SizedBox(height: 30),

                          CustomButton(
                            text: "Create Account",

                            onPressed: () async {
                              debugPrint("REGISTER BUTTON CLICKED");

                              final auth = Provider.of<AuthController>(
                                context,
                                listen: false,
                              );

                              bool success = await auth.register(
                                nameController.text.trim(),
                                emailController.text.trim(),
                                passwordController.text.trim(),
                              );

                              debugPrint("REGISTER RESULT: $success");

                              if (success) {
                                Navigator.pushReplacementNamed(
                                  context,
                                  AppRoutes.home,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Registration failed"),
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
