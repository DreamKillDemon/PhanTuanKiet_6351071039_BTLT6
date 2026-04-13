import 'package:flutter/material.dart';
import 'pick_color_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color selectedColor = Colors.grey;

  Future<void> _pickColor() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PickColorScreen(),
      ),
    );

    if (result != null && result is Color) {
      setState(() {
        selectedColor = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 150,
              height: 150,
              color: selectedColor,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _pickColor,
              child: const Text('Pick Color'),
            ),
          ],
        ),
      ),
    );
  }
}