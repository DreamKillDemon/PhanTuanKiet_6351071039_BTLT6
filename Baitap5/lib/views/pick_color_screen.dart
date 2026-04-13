import 'package:flutter/material.dart';
import '../widgets/color_item.dart';

class PickColorScreen extends StatelessWidget {
  const PickColorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pick Color')),
      body: Column(
        children: [
          ColorItem(
            color: Colors.red,
            label: 'Red',
            onTap: () {
              Navigator.pop(context, Colors.red);
            },
          ),
          ColorItem(
            color: Colors.blue,
            label: 'Blue',
            onTap: () {
              Navigator.pop(context, Colors.blue);
            },
          ),
          ColorItem(
            color: Colors.green,
            label: 'Green',
            onTap: () {
              Navigator.pop(context, Colors.green);
            },
          ),
          ColorItem(
              color: Color.fromARGB(39, 35, 07, 10),
              label: 'RGBA=#35071039',
              onTap: () {
                Navigator.pop(context, Color.fromARGB(39, 35, 07, 10));
              }
          )
        ],
      ),
    );
  }
}