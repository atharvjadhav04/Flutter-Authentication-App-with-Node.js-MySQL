import 'package:flutter/material.dart';

import '../services/api_service.dart';

class ViewDataScreen extends StatefulWidget {
  final int userId;

  const ViewDataScreen({super.key, required this.userId});

  @override
  State<ViewDataScreen> createState() => _ViewDataScreenState();
}

class _ViewDataScreenState extends State<ViewDataScreen> {
  List<dynamic> userData = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final data = await ApiService().fetchUserData(widget.userId);

    setState(() {
      userData = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (userData.isEmpty) {
      return const Center(
        child: Text("No Data Found", style: TextStyle(fontSize: 22)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),

      itemCount: userData.length,

      itemBuilder: (context, index) {
        final item = userData[index];

        return Card(
          elevation: 5,

          margin: const EdgeInsets.only(bottom: 20),

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  "Full Name : ${item["full_name"]}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "Age : ${item["age"]}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                Text(
                  "City : ${item["city"]}",
                  style: const TextStyle(fontSize: 18),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
