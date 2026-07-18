import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../projects/provider/project_provider.dart';
import '../auth/auth_controller.dart';
import '../../config/routes/app_routes.dart';

import 'user_provider.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<UserProvider>().loadUser();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProjectProvider>(context);

    final totalProjects = provider.projects.length;

    final favorites = provider.favoriteProjects.length;

    final categories = provider.projects.map((e) => e.category).toSet().length;

    final auth = Provider.of<AuthController>(context);

    final userProvider = Provider.of<UserProvider>(context);

    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("My Profile"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            CircleAvatar(
              radius: 60,

              backgroundColor: Colors.blue.shade100,

              backgroundImage:
                  userProvider.profileImage.isNotEmpty
                      ? NetworkImage(userProvider.profileImage)
                      : null,

              child:
                  userProvider.profileImage.isEmpty
                      ? Text(
                        (userProvider.userName.isEmpty
                                ? "U"
                                : userProvider.userName)
                            .substring(0, 1)
                            .toUpperCase(),

                        style: const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                      : null,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) => const EditProfileScreen(),
                    ),
                  );
                },

                icon: const Icon(Icons.edit),

                label: const Text("Edit Profile"),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              userProvider.userName.isEmpty ? "User" : userProvider.userName,

              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Text(
              userProvider.bio.isEmpty
                  ? "Flutter & Web Developer"
                  : userProvider.bio,

              style: const TextStyle(color: Colors.grey, fontSize: 18),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        children: [
                          const Icon(Icons.folder, color: Colors.blue),

                          const SizedBox(height: 8),

                          Text(
                            "$totalProjects",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Text("Projects"),
                        ],
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        children: [
                          const Icon(Icons.favorite, color: Colors.red),

                          const SizedBox(height: 8),

                          Text(
                            "$favorites",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Text("Favorites"),
                        ],
                      ),
                    ),
                  ),
                ),

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),

                      child: Column(
                        children: [
                          const Icon(Icons.category, color: Colors.green),

                          const SizedBox(height: 8),

                          Text(
                            "$categories",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Text("Categories"),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.email),

                title: const Text("Email"),

                subtitle: Text(
                  userProvider.userEmail.isEmpty
                      ? (user?.email ?? "No email")
                      : userProvider.userEmail,
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.code),
                title: const Text("GitHub"),
                subtitle: Text(
                  userProvider.github.isEmpty
                      ? "No GitHub"
                      : userProvider.github,
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(Icons.language),
                title: const Text("Portfolio"),
                subtitle: Text(
                  userProvider.portfolio.isEmpty
                      ? "No Portfolio"
                      : userProvider.portfolio,
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              child: FilledButton.icon(
                onPressed: () {},

                icon: const Icon(Icons.share),

                label: const Text("Share Profile"),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,

              child: FilledButton.icon(
                onPressed: () async {
                  await auth.logout();

                  Navigator.pushReplacementNamed(context, AppRoutes.login);
                },

                icon: const Icon(Icons.logout),

                label: const Text("Logout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
