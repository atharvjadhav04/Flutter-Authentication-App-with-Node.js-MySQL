import 'package:flutter/material.dart';
import 'add_data_screen.dart';
import 'view_data_screen.dart';

class HomeScreen extends StatefulWidget {
  final int userId;
  final String email;

  const HomeScreen({super.key, required this.userId, required this.email});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardPage(email: widget.email),

      AddDataScreen(userId: widget.userId),

      ViewDataScreen(userId: widget.userId),
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add Data"),

          BottomNavigationBarItem(icon: Icon(Icons.list), label: "View Data"),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  final String email;

  const DashboardPage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Welcome\n$email",

        textAlign: TextAlign.center,

        style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
      ),
    );
  }
}
