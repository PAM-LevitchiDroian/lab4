import '../../domain/entities/feed_data.dart';
import '../../domain/entities/doctor_detail_data.dart';
import '../../domain/repositories/medical_repository.dart';
import '../datasources/local_data_source.dart';
import '../models/user_model.dart';
import '../models/action_item_model.dart';
import '../models/speciality_model.dart';
import '../models/specialist_model.dart';
import '../models/doctor_model.dart';

class MedicalRepositoryImpl implements MedicalRepository {
  final LocalDataSource localDataSource;

  MedicalRepositoryImpl({required this.localDataSource});

  @override
  Future<FeedData> getMedicineFeed() async {
    final data = await localDataSource.getFeedData();
    
    return FeedData(
      user: UserModel.fromJson(data['user']),
      actions: (data['actions'] as List)
          .map((e) => ActionItemModel.fromJson(e))
          .toList(),
      specialities: (data['specialities'] as List)
          .map((e) => SpecialityModel.fromJson(e))
          .toList(),
      specialists: (data['specialists'] as List)
          .map((e) => SpecialistModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Future<DoctorDetailData> getDoctorDetails() async {
    final data = await localDataSource.getDoctorDetailsData();

    return DoctorDetailData(
      doctor: DoctorModel.fromJson(data['doctor']),
      appointment: data['appointment'],
      timing: (data['timing'] as List?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ?? [],
      locations: (data['locations'] as List?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ?? [],
    );
  }
}