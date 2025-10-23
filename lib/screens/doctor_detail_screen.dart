import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/doctor_controller.dart';
import '../widgets/doctor_profile_header.dart';

class DoctorDetailScreen extends StatelessWidget {
  const DoctorDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dacă ai Bindings, e mai curat Get.find<DoctorController>()
    final DoctorController controller = Get.put(DoctorController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Cardiologist'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.star_border),
            onPressed: () => controller.toggleFavorite(),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Get.snackbar('Settings', 'Settings opened'),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.doctor.value == null) {
          return const Center(child: Text('No doctor data available'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header (nume, specialitate, rating etc.)
              DoctorProfileHeader(doctor: controller.doctor.value!),
              const SizedBox(height: 12),

              // Segmented tabs: Info / History / Review
              _buildSegmentedTabs(controller),
              const SizedBox(height: 16),

              // Conținut tab
              _buildTabContent(controller),
            ],
          ),
        );
      }),
    );
  }

  // -------------------- Tabs --------------------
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
                      // ignore: deprecated_member_use
                      color: Colors.black.withOpacity(0.06),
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
          return _buildHistoryTab();
        case 2:
          return _buildReviewTab(controller);
        default:
          return _buildInfoTab(controller);
      }
    });
  }

  // -------------------- INFO TAB --------------------
  Widget _buildInfoTab(DoctorController controller) {
    final appt = controller.appointmentData.value;
    final timings = controller.timingData;
    final locs = controller.locationsData;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (appt != null) ...[
          // Card “In-Clinic Appointment”
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _appointmentCard(controller, appt),
          ),
          const SizedBox(height: 18),
        ],

        // Timing section
        _sectionTitle('Timing'),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: _wrapCards(
            items: timings.map((t) {
              final day = (t['day'] ?? '').toString();
              final time = (t['time'] ?? '').toString();
              return _smallInfoCard(
                title: day,
                subtitle: time,
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),

        // Location section
        _sectionTitle('Location'),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: _wrapCards(
            items: locs.map((l) {
              final area = (l['area'] ?? '').toString();
              final hosp = (l['hospital'] ?? '').toString();
              final addr = (l['full_address'] ?? '').toString();
              return _smallInfoCard(
                title: area,
                subtitle: '$hosp\n$addr',
                maxLines: 2,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // Cardul mare de programare (albastru deschis)
  Widget _appointmentCard(DoctorController controller, Map<String, dynamic> appt) {
    final hospital = appt['hospital'] as Map<String, dynamic>? ?? {};
    final availableDays = (appt['available_days'] as List? ?? const []);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEAF8FA), // albastru foarte deschis
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD8EEF1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: type + fee
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    (appt['type'] ?? 'In-Clinic Appointment').toString(),
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ),
                Text(
                  '${appt['currency'] ?? ''}${appt['fee'] ?? ''}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
          // Body: hospital + location + more clinic + wait time
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(hospital['name']?.toString() ?? '',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        hospital['location']?.toString() ?? '',
                        style: const TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                      ),
                    ),
                    if ((hospital['more_clinics'] as List? ?? []).isNotEmpty)
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () {
                          final list = (hospital['more_clinics'] as List)
                              .map((e) => '${e['name']}, ${e['location']}')
                              .join('\n');
                          Get.defaultDialog(
                            title: 'More clinic',
                            content: Text(list),
                          );
                        },
                        child: Text(
                          '${(hospital['more_clinics'] as List).length} More clinic',
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  hospital['wait_time']?.toString() ?? '—',
                  style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                ),

                const SizedBox(height: 12),
                // Days segmented (Today / Tomorrow / 17 Oct ...)
                _daysTabs(controller, availableDays),

                // Slots chips
                const SizedBox(height: 10),
                _slotsWrap(controller, availableDays),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _daysTabs(DoctorController controller, List availableDays) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
  height: 48, // era 36; mai mult spațiu pt 2 rânduri de text
  child: Row(
    children: List.generate(availableDays.length, (i) {
      final item = availableDays[i] as Map<String, dynamic>;
      final day = (item['day'] ?? '').toString();
      final slots = (item['slots'] as List? ?? const []);
      final isActive = i == controller.selectedDay.value;
      final slotCountLabel =
          slots.isEmpty ? '(No Slot)' : '(${slots.length} Slot${slots.length > 1 ? 's' : ''})';

      return Expanded(
        child: InkWell(
          onTap: () => controller.selectDay(i),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // nu end
            children: [
              Text(
                day,
                style: TextStyle(
                  fontSize: 12, // mai mic
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive ? const Color(0xFF111827) : const Color(0xFF6B7280),
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                slotCountLabel,
                style: const TextStyle(fontSize: 10, color: Color(0xFF9CA3AF)),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      );
    }),
  ),
),
          const SizedBox(height: 8),
          // Indicator sub taburi
          Container(
            height: 2,
            decoration: const BoxDecoration(color: Color(0xFFE5E7EB)),
            child: Align(
              alignment: Alignment(
                // underline “sliding” aproximativ
                -1.0 + (2.0 * (controller.selectedDay.value / (availableDays.isEmpty ? 1 : availableDays.length - 1)))
                    .clamp(-1.0, 1.0),
                0,
              ),
              child: FractionallySizedBox(
                widthFactor: (availableDays.isEmpty ? 1 : 1 / availableDays.length),
                child: Container(color: const Color(0xFF00BCD4)),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _slotsWrap(DoctorController controller, List availableDays) {
    return Obx(() {
      final idx = controller.selectedDay.value;
      if (availableDays.isEmpty || idx >= availableDays.length) {
        return const Text('No slots', style: TextStyle(fontSize: 13));
      }
      final slots = ((availableDays[idx] as Map<String, dynamic>)['slots'] as List? ?? const []).cast<String>();
      if (slots.isEmpty) return const Text('No slots', style: TextStyle(fontSize: 13));

      return Wrap(
        spacing: 10,
        runSpacing: 10,
        children: slots.map((s) {
          final selected = controller.selectedTimeSlot.value == s;
          return ChoiceChip(
            label: Text(s),
            selected: selected,
            onSelected: (_) => controller.selectTimeSlot(s),
            labelStyle: TextStyle(
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : const Color(0xFF111827),
            ),
            selectedColor: const Color(0xFF00BCD4),
            backgroundColor: const Color(0xFFF3F4F6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          );
        }).toList(),
      );
    });
  }

  // -------------------- HISTORY TAB --------------------
  Widget _buildHistoryTab() {
    // Când vei avea "history": [...] în JSON, poți lega aici un listview.
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          SizedBox(height: 8),
          Text('Appointment History', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          SizedBox(height: 12),
          Text('No history data in payload. Add "history": [...] to render items.',
              style: TextStyle(color: Color(0xFF6B7280))),
        ],
      ),
    );
  }

  // -------------------- REVIEW TAB --------------------
  Widget _buildReviewTab(DoctorController c) {
    final d = c.doctor.value;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          const Text('Patient Reviews', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          if (d != null)
            Text('Rating: ${d.rating.toStringAsFixed(1)}  •  Reviews: ${d.reviewsCount}',
                style: const TextStyle(color: Color(0xFF6B7280))),
          const SizedBox(height: 10),
          const Text('No reviews list in payload. Add "reviews": [...] to show comments.',
              style: TextStyle(color: Color(0xFF6B7280))),
        ],
      ),
    );
  }

  // -------------------- Helpers UI --------------------
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
    );
  }

  Widget _wrapCards({required List<Widget> items}) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items,
    );
  }

  Widget _smallInfoCard({required String title, required String subtitle, int maxLines = 1}) {
    return Container(
      width: 175,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE5E7EB)),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            // ignore: deprecated_member_use
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(
            subtitle,
            maxLines: maxLines,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280), height: 1.25),
          ),
        ],
      ),
    );
  }
}
