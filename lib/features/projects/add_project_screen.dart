import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/image_service.dart';
import 'project_model.dart';
import 'project_status.dart';
import 'provider/project_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AddProjectScreen extends StatefulWidget {
  const AddProjectScreen({super.key});

  @override
  State<AddProjectScreen> createState() => _AddProjectScreenState();
}

class _AddProjectScreenState extends State<AddProjectScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final techController = TextEditingController();
  final descriptionController = TextEditingController();
  final githubController = TextEditingController();
  final websiteController = TextEditingController();

  File? selectedImage;

  final imageService = ImageService();

  String selectedStatus = ProjectStatus.inProgress;

  @override
  void dispose() {
    titleController.dispose();
    techController.dispose();
    descriptionController.dispose();
    githubController.dispose();
    websiteController.dispose();
    super.dispose();
  }

  Future<void> saveProject() async {
    if (!_formKey.currentState!.validate()) return;

    final project = ProjectModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text.trim(),
      category: techController.text.trim(),
      description: descriptionController.text.trim(),
      githubUrl: githubController.text.trim(),
      websiteUrl: websiteController.text.trim(),
      imageUrl: selectedImage?.path ?? "",
      isFavorite: false,
      status: selectedStatus,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      tags: const [],
      userId: FirebaseAuth.instance.currentUser!.uid,
    );

    try {
      await Provider.of<ProjectProvider>(
        context,
        listen: false,
      ).addProject(project);

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      debugPrint("SAVE ERROR: $e");
    }
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Project")),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              GestureDetector(
                onTap: () async {
                  final image = await imageService.pickImage();

                  if (image != null) {
                    setState(() {
                      selectedImage = image;
                    });
                  }
                },
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade400),
                  ),
                  child:
                      selectedImage == null
                          ? const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_a_photo_outlined, size: 55),
                              SizedBox(height: 10),
                              Text("Select Project Image"),
                            ],
                          )
                          : ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.file(
                              selectedImage!,
                              fit: BoxFit.cover,
                            ),
                          ),
                ),
              ),

              const SizedBox(height: 25),

              TextFormField(
                controller: titleController,
                decoration: inputDecoration("Project Name"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Project name is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: techController,
                decoration: inputDecoration("Technology"),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Technology is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: descriptionController,
                maxLines: 4,
                decoration: inputDecoration("Description"),
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: inputDecoration("Project Status"),
                items:
                    ProjectStatus.values.map((status) {
                      return DropdownMenuItem<String>(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedStatus = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: githubController,
                keyboardType: TextInputType.url,
                decoration: inputDecoration("GitHub URL"),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: websiteController,
                keyboardType: TextInputType.url,
                decoration: inputDecoration("Website URL"),
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: saveProject,
                  icon: const Icon(Icons.save),
                  label: const Text("Save Project"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
