// AM ȘTERS LINIA: import 'package:app/domain/entities/Specialist.dart'; 

import 'package:app/presentation/widgets/doctor_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_theme.dart';
import '../screens/doctor_detail_screen.dart';

// Păstrăm doar acest import (scris cu litere mici):
import '../../domain/entities/specialist.dart';

class SpecialistsSection extends StatelessWidget {
  final List<Specialist> specialists;

  const SpecialistsSection({
    super.key,
    required this.specialists,
  });

  @override
  Widget build(BuildContext context) {
    if (specialists.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Specialists',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              TextButton(
                onPressed: () {
                  // Navigate la lista completă
                  // ignore: avoid_print
                  print('View all specialists');
                },
                child: const Text(
                  'View all >',
                  style: TextStyle(
                    color: AppTheme.primaryColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 260,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: specialists.length,
            itemBuilder: (context, index) {
              final specialist = specialists[index];
              return DoctorCard(
                specialist: specialist,
                onTap: () {
                  // Navigate la doctor detail
                  Get.to(() => const DoctorDetailScreen());
                },
              );
            },
          ),
        ),
      ],
    );
  }
}