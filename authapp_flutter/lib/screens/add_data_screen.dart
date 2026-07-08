import 'package:flutter/material.dart';

import '../services/api_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';

class AddDataScreen extends StatefulWidget {
  final int userId;

  const AddDataScreen({super.key, required this.userId});

  @override
  State<AddDataScreen> createState() => _AddDataScreenState();
}

class _AddDataScreenState extends State<AddDataScreen> {
  final fullNameController = TextEditingController();
  final ageController = TextEditingController();
  final cityController = TextEditingController();

  @override
  void dispose() {
    fullNameController.dispose();
    ageController.dispose();
    cityController.dispose();
    super.dispose();
  }

  Future<void> saveData() async {
    if (fullNameController.text.isEmpty ||
        ageController.text.isEmpty ||
        cityController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    final response = await ApiService().saveUserData(
      userId: widget.userId,
      fullName: fullNameController.text.trim(),
      age: int.parse(ageController.text),
      city: cityController.text.trim(),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response["message"])));

    fullNameController.clear();
    ageController.clear();
    cityController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add User Data")),
      body: Center(
        child: SizedBox(
          width: 450,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "User Information",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 30),

                CustomTextField(
                  controller: fullNameController,
                  label: "Full Name",
                  icon: Icons.person,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: ageController,
                  label: "Age",
                  icon: Icons.cake,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: cityController,
                  label: "City",
                  icon: Icons.location_city,
                ),

                const SizedBox(height: 30),

                CustomButton(text: "Save Data", onPressed: saveData),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
