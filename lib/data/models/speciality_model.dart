import '../../domain/entities/speciality.dart';

class SpecialityModel extends Speciality {
  SpecialityModel({
    required super.id,
    required super.name,
    required super.icon,
  });

  factory SpecialityModel.fromJson(Map<String, dynamic> json) {
    return SpecialityModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      icon: json['icon'] ?? '',
    );
  }
}