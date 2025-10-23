import 'package:get/get.dart';
import '../models/doctor_model.dart';
import '../services/data_service.dart';

class DoctorController extends GetxController {
  final isLoading = true.obs;

  final doctor = Rxn<DoctorModel>();
  final selectedTab = 0.obs;
  final selectedDay = 0.obs; // start cu ziua 0

  final selectedTimeSlot = ''.obs;

  // Date din JSON (dacă nu ai modele dedicate încă)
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
      final data = await DataService.getDoctorDetails();

      // <<— CHEIA FIX: intră în doctorDetails dacă există
      final details = (data['doctorDetails'] is Map<String, dynamic>)
          ? Map<String, dynamic>.from(data['doctorDetails'])
          : Map<String, dynamic>.from(data);

      doctor.value = DoctorModel.fromJson(details['doctor']);

      appointmentData.value =
          details['appointment'] == null ? null : Map<String, dynamic>.from(details['appointment']);

      timingData.assignAll(
        (details['timing'] as List? ?? const [])
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList(),
      );

      locationsData.assignAll(
        (details['locations'] as List? ?? const [])
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList(),
      );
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
    // dacă DoctorModel are isFavorite, fă un copyWith/clone care schimbă flagul
    doctor.value = d.copyWith(isFavorite: !(d.isFavorite));
    doctor.refresh();
    Get.snackbar('Favorite', (doctor.value!.isFavorite) ? 'Added to favorites' : 'Removed from favorites');
  }
}
