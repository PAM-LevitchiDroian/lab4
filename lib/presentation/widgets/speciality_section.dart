
import 'package:app/domain/entities/speciality.dart';
import 'package:app/presentation/widgets/speciality_chip.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SpecialitySection extends StatelessWidget {
  final List<Speciality> specialities;

  const SpecialitySection({
    super.key,
    required this.specialities,
  });

  @override
  Widget build(BuildContext context) {
    if (specialities.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Text(
            'Specialities most relevant to you',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
        ),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: specialities.length,
            itemBuilder: (context, index) {
              final speciality = specialities[index];
              return SpecialityChip(
                name: speciality.name,
                iconUrl: speciality.icon,
                onTap: () {
                  // Navigate sau filtrează după specialitate
                  // ignore: avoid_print
                  print('Selected: ${speciality.name}');
                },
              );
            },
          ),
        ),
      ],
    );
  }
}