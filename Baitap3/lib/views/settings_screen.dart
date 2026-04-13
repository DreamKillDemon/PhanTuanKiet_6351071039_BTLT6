import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '6351071039',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32, // 👈 to giống hình bạn vẽ
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            CustomButton(
              title: 'Back',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}