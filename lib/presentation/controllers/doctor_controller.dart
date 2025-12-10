import 'package:get/get.dart';
import '../../core/usecase/usecase.dart';
import '../../domain/entities/doctor.dart';
import '../../domain/usecases/get_doctor_details.dart';

class DoctorController extends GetxController {
  final GetDoctorDetails getDoctorDetails;

  DoctorController({required this.getDoctorDetails});

  final isLoading = true.obs;
  final doctor = Rxn<Doctor>();
  
  // UI States
  final selectedTab = 0.obs;
  final selectedDay = 0.obs; 
  final selectedTimeSlot = ''.obs;

  final appointmentData = Rxn<Map<String, dynamic>>();
  final timingData = <Map<String, dynamic>>[].obs;
  final locationsData = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDoctorDetails();
  }

  Future<void> loadDoctorDetails() async {
    isLoading.value = true;
    try {
      final data = await getDoctorDetails(NoParams());

      doctor.value = data.doctor;
      appointmentData.value = data.appointment;
      timingData.assignAll(data.timing);
      locationsData.assignAll(data.locations);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load doctor details: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void changeTab(int index) => selectedTab.value = index;

  void selectDay(int index) {
    selectedDay.value = index;
    selectedTimeSlot.value = '';
  }

  void selectTimeSlot(String time) {
    selectedTimeSlot.value = time;
    Get.snackbar('Selected', time);
  }

  void toggleFavorite() {
    final d = doctor.value;
    if (d == null) return;
    // Notă: Într-o aplicație reală, ai avea un UseCase "ToggleFavorite"
    // Aici doar simulăm în UI pentru moment
    // Deoarece Doctor e "final" (immutable entity), nu îl putem modifica direct,
    // așa că doar afișăm mesajul. 
    Get.snackbar('Favorite', 'Favorite functionality requires implementation');
  }
}