import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ServiceCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final bool isEmergency;
  final double height;

  const ServiceCard({
    super.key,
    required this.title,
    required this.imageUrl,
    this.isEmergency = false,
    this.height = 120,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Imagine de pe internet
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey[200],
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  // ignore: deprecated_member_use
                  color: isEmergency ? AppTheme.emergencyRed.withOpacity(0.1) : Colors.grey[200],
                  child: Icon(
                    _getIconForService(),
                    size: 40,
                    color: isEmergency ? AppTheme.emergencyRed : Colors.grey[400],
                  ),
                );
              },
            ),
            
            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: isEmergency
                      ? [
                          // ignore: deprecated_member_use
                          AppTheme.emergencyRed.withOpacity(0.6),
                          // ignore: deprecated_member_use
                          AppTheme.emergencyRed.withOpacity(0.85),
                        ]
                      : [
                          // ignore: deprecated_member_use
                          Colors.black.withOpacity(0.2),
                          // ignore: deprecated_member_use
                          Colors.black.withOpacity(0.5),
                        ],
                ),
              ),
            ),
            
            // Text
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.black54,
                          offset: Offset(0, 1),
                          blurRadius: 3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // SOS Badge
            if (isEmergency)
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'SOS',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE53935),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForService() {
    switch (title) {
      case 'Book Appointment':
        return Icons.calendar_today;
      case 'Instant Video Consult':
        return Icons.video_call;
      case 'Medicines':
        return Icons.medication;
      case 'Lab Tests':
        return Icons.biotech;
      case 'Emergency':
        return Icons.emergency;
      default:
        return Icons.medical_services;
    }
  }
}