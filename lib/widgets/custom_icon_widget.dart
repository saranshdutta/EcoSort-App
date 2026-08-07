import 'package:flutter/material.dart';

class CustomIconWidget extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final double size;
  final Color? backgroundColor;
  final double padding;

  const CustomIconWidget({
    super.key,
    required this.icon,
    this.color,
    this.size = 24,
    this.backgroundColor,
    this.padding = 8,
  });

  @override
  Widget build(BuildContext context) {
    if (backgroundColor == null) {
      return Icon(icon, color: color, size: size);
    }
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: color, size: size),
    );
  }
}
