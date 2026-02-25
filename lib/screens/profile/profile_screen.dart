import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Variable to store the selected profile image
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  // Function to pick an image from the gallery
  Future<void> _pickImage() async {
    // Open the gallery and allow the user to pick an image
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path); // Update the profile image
      });
    }
  }

  // Dummy user data
  final String userName = "Username";
  final String userEmail = "Email-id";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          // Optional settings icon
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Handle settings logic here
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Picture
            Center(
              child: Stack(
                clipBehavior: Clip
                    .none, // Allow camera icon to float over the CircleAvatar
                children: [
                  // Display profile image, or a default image if no image is selected
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: _profileImage != null
                        ? FileImage(_profileImage!) // Show selected image
                        : const NetworkImage(
                            "https://www.google.com/imgres?q=avatar2.png&imgurl=https%3A%2F%2Fw7.pngwing.com%2Fpngs%2F796%2F876%2Fpng-transparent-avatar-boy-cheerful-mark-avatar-vol-2-icon-thumbnail.png&imgrefurl=https%3A%2F%2Fwww.pngwing.com%2Fen%2Fsearch%3Fq%3Davatar%2B2&docid=nldCgFhLdQfwmM&tbnid=Rvyib5ybR0A-SM&vet=12ahUKEwj9xeuLzNaJAxXYiK8BHXC6DoEQM3oECF8QAA..i&w=360&h=360&hcb=2&ved=2ahUKEwj9xeuLzNaJAxXYiK8BHXC6DoEQM3oECF8QAA", // Default image
                          ) as ImageProvider,
                  ),
                  Positioned(
                    bottom: -10,
                    right: -10,
                    child: IconButton(
                      icon: const Icon(
                        Icons.camera_alt,
                        size: 30,
                        color: Colors.orange,
                      ),
                      onPressed:
                          _pickImage, // Call the pickImage function when clicked
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // User's Name
            Center(
              child: Text(
                userName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ),
            const SizedBox(height: 10),

            // User's Email
            Center(
              child: Text(
                userEmail,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.orange,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
