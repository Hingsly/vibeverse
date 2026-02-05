import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Profile")),
      body: Column(
        children: const [
          SizedBox(height: 30),
          CircleAvatar(radius: 40),
          SizedBox(height: 10),
          Text("Username", style: TextStyle(color: Colors.white)),
          SizedBox(height: 5),
          Text("No filters. Just vibes.",
              style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
