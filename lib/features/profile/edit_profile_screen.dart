import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/user_service.dart';
import 'dart:io';

import '../../services/image_picker_service.dart';
import '../../services/storage_service.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final UserService _userService = UserService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final ImagePickerService _imagePickerService = ImagePickerService();
  final StorageService _storageService = StorageService();

  File? selectedImage;
  final nameController = TextEditingController();
  final bioController = TextEditingController();
  final githubController = TextEditingController();
  final portfolioController = TextEditingController();
  String profileImage = "";
  @override
  void initState() {
    super.initState();

    loadUserData();
  }

  Future<void> loadUserData() async {
    final user = _auth.currentUser;

    debugPrint("CURRENT USER UID: ${user?.uid}");

    if (user == null) {
      debugPrint("NO USER LOGIN");
      return;
    }

    final data = await _userService.getUser(user.uid);

    debugPrint("USER DATA: $data");

    if (data != null) {
      nameController.text = data["name"] ?? "";
      bioController.text = data["bio"] ?? "";
      githubController.text = data["github"] ?? "";
      portfolioController.text = data["portfolio"] ?? "";
      profileImage = data["profileImage"] ?? "";

      setState(() {});
    } else {
      debugPrint("NO USER DOCUMENT FOUND");
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    bioController.dispose();
    githubController.dispose();
    portfolioController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Profile"), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            GestureDetector(
              onTap: () async {
                final image = await _imagePickerService.pickImage();

                if (image != null) {
                  setState(() {
                    selectedImage = image;
                  });
                }
              },

              child: CircleAvatar(
                radius: 60,

                backgroundImage:
                    selectedImage != null
                        ? FileImage(selectedImage!)
                        : profileImage.isNotEmpty
                        ? NetworkImage(profileImage)
                        : null,

                child:
                    selectedImage == null && profileImage.isEmpty
                        ? const Icon(Icons.person, size: 60)
                        : null,
              ),
            ),
            const SizedBox(height: 30),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Full Name",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: bioController,
              decoration: const InputDecoration(
                labelText: "Bio",
                prefixIcon: Icon(Icons.info),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: githubController,
              decoration: const InputDecoration(
                labelText: "GitHub",
                prefixIcon: Icon(Icons.code),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: portfolioController,
              decoration: const InputDecoration(
                labelText: "Portfolio",
                prefixIcon: Icon(Icons.language),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,

              height: 55,

              child: FilledButton.icon(
                onPressed: () async {
                  final user = _auth.currentUser;

                  debugPrint("SAVE BUTTON CLICKED");

                  if (user == null) {
                    debugPrint("NO CURRENT USER");

                    return;
                  }

                  debugPrint("USER UID: ${user.uid}");

                  try {
                    String? photoUrl;

                    // رفع الصورة إذا قام المستخدم باختيار صورة
                    if (selectedImage != null) {
                      photoUrl = await _storageService.uploadImage(
                        image: selectedImage!,
                        folder: "profile_images",
                      );
                    }

                    await _userService.updateUser(
                      uid: user.uid,

                      name: nameController.text.trim(),

                      bio: bioController.text.trim(),

                      github: githubController.text.trim(),

                      portfolio: portfolioController.text.trim(),

                      photoUrl: photoUrl,
                    );

                    debugPrint("FIRESTORE UPDATE SUCCESS");

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Profile updated successfully"),
                        ),
                      );

                      Navigator.pop(context);
                    }
                  } catch (e) {
                    debugPrint("FIRESTORE UPDATE ERROR: $e");

                    if (context.mounted) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  }
                },

                icon: const Icon(Icons.save),

                label: const Text("Save Changes"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
