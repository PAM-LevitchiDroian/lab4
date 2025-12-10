import '../entities/feed_data.dart';
import '../entities/doctor_detail_data.dart';

abstract class MedicalRepository {
  Future<FeedData> getMedicineFeed();
  Future<DoctorDetailData> getDoctorDetails();
}