import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SpecialityChip extends StatelessWidget {
  final String name;
  final String iconUrl;
  final VoidCallback? onTap;

  const SpecialityChip({
    super.key,
    required this.name,
    required this.iconUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        width: 80,
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: AppTheme.primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Image.network(
                    iconUrl,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        _getIconForSpeciality(name),
                        color: AppTheme.primaryColor,
                        size: 28,
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForSpeciality(String name) {
    switch (name.toLowerCase()) {
      case 'eye specialist':
        return Icons.remove_red_eye_outlined;
      case 'dentist':
        return Icons.medical_services;
      case 'cardiologist':
        return Icons.favorite_outline;
      case 'pulmonologist':
        return Icons.air;
      case 'physiotherapist':
        return Icons.accessibility_new;
      default:
        return Icons.local_hospital;
    }
  }
}