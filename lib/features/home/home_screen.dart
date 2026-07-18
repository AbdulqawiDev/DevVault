import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../auth/auth_controller.dart';
import '../projects/add_project_screen.dart';
import '../projects/project_details_screen.dart';
import '../projects/provider/project_provider.dart';
import 'widgets/statistics_card.dart';
import 'widgets/project_chart.dart';
import 'widgets/recent_project_card.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final projectProvider = Provider.of<ProjectProvider>(context);
    final auth = Provider.of<AuthController>(context);
    final user = FirebaseAuth.instance.currentUser;

    final userName =
        user?.displayName ?? user?.email?.split("@").first ?? "Developer";

    final projects = projectProvider.projects;
    final favorites = projectProvider.favoriteProjects.length;
    final categories = projects.map((e) => e.category).toSet().length;
    final completed = projects.where((e) => e.status == "Completed").length;

    final inProgress = projects.where((e) => e.status == "In Progress").length;

    final archived = projects.where((e) => e.status == "Archived").length;
    final Map<String, int> technologyCount = {};
    if (auth.userName == null) {
      auth.loadUserName();
    }
    for (final project in projects) {
      technologyCount.update(
        project.category,
        (value) => value + 1,
        ifAbsent: () => 1,
      );
    }

    String mostUsedTechnology = "No Data";
    int mostUsedCount = 0;

    if (technologyCount.isNotEmpty) {
      final sorted =
          technologyCount.entries.toList()
            ..sort((a, b) => b.value.compareTo(a.value));

      mostUsedTechnology = sorted.first.key;
      mostUsedCount = sorted.first.value;
    }
    return Scaffold(
      appBar: AppBar(title: const Text("DevVault"), centerTitle: true),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 15,
                  offset: Offset(0, 8),
                ),
              ],
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xff2563EB), Color(0xff1E40AF)],
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  () {
                    final hour = DateTime.now().hour;

                    if (hour < 12) {
                      return "☀️ Good Morning";
                    } else if (hour < 18) {
                      return "🌤 Good Afternoon";
                    } else {
                      return "🌙 Good Evening";
                    }
                  }(),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  userName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "DevVault Dashboard",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),

                Text(
                  DateTime.now().toString().split(" ")[0],

                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    CircleAvatar(
                      radius: 25,
                      backgroundColor: Colors.white,
                      child: Image.asset(
                        "assets/icons/splash_logo.png",
                        width: 38,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${projects.length} Projects",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          "$favorites Favorites • $categories Categories",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),

                        const Text(
                          "Manage your portfolio",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Developer Dashboard",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 30),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                StatisticsCard(
                  title: "Projects",
                  value: projects.length.toString(),
                  icon: Icons.folder,
                  color: Colors.blue,
                ),

                const SizedBox(width: 15),

                StatisticsCard(
                  title: "Completed",
                  value: completed.toString(),
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),

                const SizedBox(width: 15),

                StatisticsCard(
                  title: "In Progress",
                  value: inProgress.toString(),
                  icon: Icons.autorenew,
                  color: Colors.orange,
                ),

                const SizedBox(width: 15),

                StatisticsCard(
                  title: "Favorites",
                  value: favorites.toString(),
                  icon: Icons.star,
                  color: Colors.amber,
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Project Status",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.blue.shade100,
                    child: const Icon(
                      Icons.auto_awesome,
                      color: Colors.blue,
                      size: 32,
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Most Used Technology",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          mostUsedTechnology,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          "$mostUsedCount Projects",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Projects Analytics",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          const ProjectChart(),

          const SizedBox(height: 15),

          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Recent Projects",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              TextButton.icon(
                onPressed: () {
                  // لاحقًا سنفتح شاشة جميع المشاريع
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text("View All"),
              ),
            ],
          ),

          const SizedBox(height: 15),

          if (projects.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(35),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: const [
                  Icon(Icons.folder_open, size: 70, color: Colors.grey),

                  SizedBox(height: 15),

                  Text(
                    "No Projects Found",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Tap the + button below to add your first project.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          else
            ...projects.reversed
                .take(5)
                .map(
                  (project) => RecentProjectCard(
                    project: project,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) => ProjectDetailsScreen(project: project),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),

      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     Navigator.push(
      //       context,
      //       MaterialPageRoute(builder: (_) => const AddProjectScreen()),
      //     );
      //   },
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}
