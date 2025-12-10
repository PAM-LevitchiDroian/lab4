import 'package:get/get.dart';
import '../../data/datasources/local_data_source.dart';
import '../../data/repositories/medical_repository_impl.dart';
import '../../domain/repositories/medical_repository.dart';
import '../../domain/usecases/get_medicine_feed.dart';
import '../../domain/usecases/get_doctor_details.dart';
import '../controllers/home_controller.dart';
import '../controllers/doctor_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // 1. Data Source
    Get.lazyPut<LocalDataSource>(() => LocalDataSourceImpl());

    // 2. Repository
    Get.lazyPut<MedicalRepository>(() => MedicalRepositoryImpl(
      localDataSource: Get.find(),
    ));

    // 3. Use Cases
    Get.lazyPut(() => GetMedicineFeed(Get.find()));
    Get.lazyPut(() => GetDoctorDetails(Get.find()));

    // 4. Controllers
    Get.lazyPut(() => HomeController(getMedicineFeed: Get.find()));
    Get.lazyPut(() => DoctorController(getDoctorDetails: Get.find()));
  }
}