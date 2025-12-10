import 'package:app/domain/entities/action_item.dart';
import 'package:flutter/material.dart';
import 'service_card.dart';

class ServiceGrid extends StatelessWidget {
  final List<ActionItem> actions;

  const ServiceGrid({
    super.key,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Rând 1: primele 2 servicii
          if (actions.length >= 2)
            Row(
              children: [
                Expanded(
                  child: ServiceCard(
                    title: actions[0].title,
                    imageUrl: actions[0].image,
                    isEmergency: actions[0].title == 'Emergency',
                    height: 120,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ServiceCard(
                    title: actions[1].title,
                    imageUrl: actions[1].image,
                    isEmergency: actions[1].title == 'Emergency',
                    height: 120,
                  ),
                ),
              ],
            ),
          
          const SizedBox(height: 12),
          
          // Rând 2: următoarele 3 servicii
          if (actions.length >= 5)
            Row(
              children: [
                Expanded(
                  child: ServiceCard(
                    title: actions[2].title,
                    imageUrl: actions[2].image,
                    isEmergency: actions[2].title == 'Emergency',
                    height: 110,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ServiceCard(
                    title: actions[3].title,
                    imageUrl: actions[3].image,
                    isEmergency: actions[3].title == 'Emergency',
                    height: 110,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ServiceCard(
                    title: actions[4].title,
                    imageUrl: actions[4].image,
                    isEmergency: actions[4].title == 'Emergency',
                    height: 110,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}