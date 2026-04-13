import 'package:flutter/material.dart';
import '../widgets/custom_button.dart';
import '../utils/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: CustomButton(
          title: 'Go to About 6351071039',
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.about);
          },
        ),
      ),
    );
  }
}