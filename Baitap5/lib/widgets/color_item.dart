import 'package:flutter/material.dart';

class ColorItem extends StatelessWidget {
  final Color color;
  final String label;
  final VoidCallback onTap;

  const ColorItem({
    super.key,
    required this.color,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 30,
        height: 30,
        color: color,
      ),
      title: Text(label),
      onTap: onTap,
    );
  }
}