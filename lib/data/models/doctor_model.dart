import '../../domain/entities/doctor.dart';

class DoctorModel extends Doctor {
  DoctorModel({
    required super.id,
    required super.name,
    required super.speciality,
    required super.qualification,
    required super.profileImage,
    required super.rating,
    required super.reviewsCount,
    required super.yearsOfExperience,
    required super.patientsTreated,
    required super.isFavorite,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      speciality: json['speciality'] ?? '',
      qualification: json['qualification'] ?? '',
      profileImage: json['profile_image'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewsCount: json['reviews_count'] ?? 0,
      yearsOfExperience: json['years_of_experience'] ?? 0,
      patientsTreated: json['patients_treated'] ?? 0,
      isFavorite: json['is_favorite'] ?? false,
    );
  }
}