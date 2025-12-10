import '../../domain/entities/specialist.dart';

class SpecialistModel extends Specialist {
  SpecialistModel({
    required super.id,
    required super.name,
    required super.speciality,
    required super.rating,
    required super.available,
    required super.image,
  });

  factory SpecialistModel.fromJson(Map<String, dynamic> json) {
    return SpecialistModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      speciality: json['speciality'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      available: json['available'] ?? false,
      image: json['image'] ?? '',
    );
  }
}