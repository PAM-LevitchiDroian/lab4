class DoctorModel {
  final int id;
  final String name;
  final String speciality;
  final String qualification;
  final String profileImage;
  final double rating;
  final int reviewsCount;
  final int yearsOfExperience;
  final int patientsTreated;
  final bool isFavorite;

  DoctorModel({
    required this.id,
    required this.name,
    required this.speciality,
    required this.qualification,
    required this.profileImage,
    required this.rating,
    required this.reviewsCount,
    required this.yearsOfExperience,
    required this.patientsTreated,
    required this.isFavorite,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'],
      name: json['name'],
      speciality: json['speciality'],
      qualification: json['qualification'],
      profileImage: json['profile_image'],
      rating: json['rating'].toDouble(),
      reviewsCount: json['reviews_count'],
      yearsOfExperience: json['years_of_experience'],
      patientsTreated: json['patients_treated'],
      isFavorite: json['is_favorite'],
    );
  }

  DoctorModel? copyWith({required bool isFavorite}) {
    return null;
  }
}