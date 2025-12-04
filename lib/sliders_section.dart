import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/border_radius_provider.dart';

class SlidersSection extends StatelessWidget {
  const SlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BorderRadiusProvider>();

    // Правильний метод — повертає Widget
    Widget buildSlider({
      required String label,
      required double value,
      required Function(double) onChanged,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ${value.toStringAsFixed(2)}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Slider(
            value: value,
            min: 0,
            max: 100,
            onChanged: onChanged,
          ),
        ],
      );
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: buildSlider(
                label: "TL",
                value: provider.topLeft,
                onChanged: provider.setTopLeft,
              ),
            ),
            Expanded(
              child: buildSlider(
                label: "TR",
                value: provider.topRight,
                onChanged: provider.setTopRight,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              child: buildSlider(
                label: "BL",
                value: provider.bottomLeft,
                onChanged: provider.setBottomLeft,
              ),
            ),
            Expanded(
              child: buildSlider(
                label: "BR",
                value: provider.bottomRight,
                onChanged: provider.setBottomRight,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
