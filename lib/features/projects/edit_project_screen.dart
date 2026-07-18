import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/image_service.dart';
import 'project_model.dart';
import 'project_status.dart';
import 'provider/project_provider.dart';

class EditProjectScreen extends StatefulWidget {
  final ProjectModel project;

  const EditProjectScreen({super.key, required this.project});

  @override
  State<EditProjectScreen> createState() => _EditProjectScreenState();
}

class _EditProjectScreenState extends State<EditProjectScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController titleController;
  late TextEditingController techController;
  late TextEditingController descriptionController;
  late TextEditingController githubController;
  late TextEditingController websiteController;

  late String selectedStatus;

  File? selectedImage;

  final imageService = ImageService();

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(text: widget.project.title);

    techController = TextEditingController(text: widget.project.category);

    descriptionController = TextEditingController(
      text: widget.project.description,
    );

    githubController = TextEditingController(text: widget.project.githubUrl);

    websiteController = TextEditingController(text: widget.project.websiteUrl);

    selectedStatus = widget.project.status;

    if (widget.project.imageUrl.isNotEmpty) {
      selectedImage = File(widget.project.imageUrl);
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    techController.dispose();
    descriptionController.dispose();
    githubController.dispose();
    websiteController.dispose();
    super.dispose();
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  void updateProject() {
    if (!_formKey.currentState!.validate()) return;

    final updatedProject = ProjectModel(
      id: widget.project.id,
      title: titleController.text.trim(),
      category: techController.text.trim(),
      description: descriptionController.text.trim(),
      githubUrl: githubController.text.trim(),
      websiteUrl: websiteController.text.trim(),
      imageUrl: selectedImage?.path ?? "",
      isFavorite: widget.project.isFavorite,

      status: selectedStatus,

      createdAt: widget.project.createdAt,

      updatedAt: DateTime.now(),

      tags: widget.project.tags,
      userId: widget.project.userId,
    );

    Provider.of<ProjectProvider>(
      context,
      listen: false,
    ).updateProject(updatedProject);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Project")),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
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
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey),
                  ),
                  child:
                      selectedImage == null
                          ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add_a_photo, size: 50),
                                SizedBox(height: 10),
                                Text("Select Project Image"),
                              ],
                            ),
                          )
                          : ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.file(
                              selectedImage!,
                              fit: BoxFit.cover,
                            ),
                          ),
                ),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: titleController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Project name is required";
                  }
                  return null;
                },
                decoration: inputDecoration("Project Name"),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: techController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Technology is required";
                  }
                  return null;
                },
                decoration: inputDecoration("Technology"),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: descriptionController,
                maxLines: 3,
                decoration: inputDecoration("Description"),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                value: selectedStatus,
                decoration: inputDecoration("Project Status"),
                items:
                    ProjectStatus.values.map((status) {
                      return DropdownMenuItem(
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

              const SizedBox(height: 20),

              TextFormField(
                controller: githubController,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: "GitHub URL",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.code),
                ),
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: websiteController,
                keyboardType: TextInputType.url,
                decoration: const InputDecoration(
                  labelText: "Website URL",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.language),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: updateProject,
                  icon: const Icon(Icons.save),
                  label: const Text("Update Project"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
