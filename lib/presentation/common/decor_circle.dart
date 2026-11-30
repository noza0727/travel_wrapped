import 'package:flutter/widgets.dart';

/// Flat colored circle used as a soft background shape.
class DecorCircle extends StatelessWidget {
  const DecorCircle({super.key, required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}
