import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Import Controller
import '../controllers/doctor_controller.dart';

// Import Widgets
import '../widgets/doctor_profile_header.dart';

class DoctorDetailScreen extends StatelessWidget {
  const DoctorDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Injectăm controller-ul găsit în memorie
    final DoctorController controller = Get.find<DoctorController>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Cardiologist', style: TextStyle(color: Colors.black)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.star_border, color: Colors.black),
            onPressed: () => controller.toggleFavorite(),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.black),
            onPressed: () => Get.snackbar('Settings', 'Settings opened'),
          ),
        ],
      ),
      body: Obx(() {
        // 2. Loading State
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // 3. Null Check
        if (controller.doctor.value == null) {
          return const Center(child: Text('No doctor data available'));
        }

        final doctorEntity = controller.doctor.value!;

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Profil
              DoctorProfileHeader(doctor: doctorEntity),
              
              const SizedBox(height: 12),

              // Tabs (Info, History, Review)
              _buildSegmentedTabs(controller),
              
              const SizedBox(height: 16),

              // Conținutul Tab-urilor
              _buildTabContent(controller),
            ],
          ),
        );
      }),
    );
  }

  // --- Widgets Interne ---

  Widget _buildSegmentedTabs(DoctorController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Obx(() {
        final idx = controller.selectedTab.value;
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF1F3F5),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(4),
          child: Row(
            children: [
              _segItem('Info', 0, idx == 0, () => controller.changeTab(0)),
              _segItem('History', 1, idx == 1, () => controller.changeTab(1)),
              _segItem('Review', 2, idx == 2, () => controller.changeTab(2)),
            ],
          ),
        );
      }),
    );
  }

  Widget _segItem(String title, int index, bool active, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: active
                ? [
                    BoxShadow(
                      // FIX: Folosim withValues(alpha: ...) în loc de withOpacity
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 3),
                    )
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: active ? FontWeight.w600 : FontWeight.w500,
              color: active ? const Color(0xFF111827) : const Color(0xFF6B7280),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(DoctorController controller) {
    return Obx(() {
      switch (controller.selectedTab.value) {
        case 0:
          return _buildInfoTab(controller);
        case 1:
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("History functionality coming soon"),
            ),
          );
        case 2:
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text("Reviews functionality coming soon"),
            ),
          );
        default:
          return const SizedBox();
      }
    });
  }

  Widget _buildInfoTab(DoctorController controller) {
    // Exemplu simplu de afișare a datelor din controller
    // În realitate, aici ai pune widget-ul InfoTabContent complex
    final timing = controller.timingData;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "About Doctor", 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
          ),
          const SizedBox(height: 8),
          Text(
            "Dr. ${controller.doctor.value?.name ?? ''} is a highly skilled specialist...",
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          const Text(
            "Working Hours", 
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
          ),
          const SizedBox(height: 8),
          ...timing.map((t) => Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(t['day'] ?? '', style: const TextStyle(fontWeight: FontWeight.w500)),
                Text(t['time'] ?? '', style: const TextStyle(color: Colors.grey)),
              ],
            ),
          )),
        ],
      ),
    );
  }
}