import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/border_radius_provider.dart';

class BlueBox extends StatelessWidget {
  const BlueBox({super.key});

  @override
  Widget build(BuildContext context) {
    final radius = context.watch<BorderRadiusProvider>().radius;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: radius,
      ),
    );
  }
}
