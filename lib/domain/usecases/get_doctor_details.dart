import '../../core/usecase/usecase.dart';
import '../entities/doctor_detail_data.dart';
import '../repositories/medical_repository.dart';

class GetDoctorDetails implements UseCase<DoctorDetailData, NoParams> {
  final MedicalRepository repository;

  GetDoctorDetails(this.repository);

  @override
  Future<DoctorDetailData> call(NoParams params) async {
    return await repository.getDoctorDetails();
  }
}