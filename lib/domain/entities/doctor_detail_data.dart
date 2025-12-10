import 'doctor.dart';

class DoctorDetailData {
  final Doctor doctor;
  // Păstrăm Map pentru structurile complexe nestandardizate momentan (Appointment, Timing)
  // Ideal ar fi să creezi entități și pentru acestea.
  final Map<String, dynamic>? appointment; 
  final List<Map<String, dynamic>> timing;
  final List<Map<String, dynamic>> locations;

  DoctorDetailData({
    required this.doctor,
    this.appointment,
    required this.timing,
    required this.locations,
  });
}