import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/currency_formatter.dart';
import '../../providers/providers.dart';

class SchedulePickupScreen extends ConsumerStatefulWidget {
  final String orderType;
  const SchedulePickupScreen({super.key, required this.orderType});

  @override
  ConsumerState<SchedulePickupScreen> createState() => _SchedulePickupScreenState();
}

class _SchedulePickupScreenState extends ConsumerState<SchedulePickupScreen> {
  int _selectedDateIndex = 0;
  int _selectedTimeIndex = 0;

  final List<String> _dates = ['Tomorrow, Aug 28', 'Friday, Aug 29', 'Saturday, Aug 30'];
  final List<String> _timeSlots = ['8:00 AM - 11:00 AM', '11:00 AM - 2:00 PM', '3:00 PM - 6:00 PM'];

  @override
  Widget build(BuildContext context) {
    final laundryState = ref.watch(laundryProvider);
    final authState = ref.watch(authProvider);

    final address = '${authState.user?.currentLga ?? "AMAC"}, ${authState.user?.currentState ?? "Abuja"}';

    return Scaffold(
      backgroundColor: AppColors.milk,
      appBar: AppBar(
        title: const Text('Schedule Pickup'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Date Selection
            Text(
              'PICKUP DATE',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: List.generate(_dates.length, (index) {
                final isSelected = _selectedDateIndex == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedDateIndex = index),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.charcoal : AppColors.cardWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: isSelected ? Colors.transparent : AppColors.borderLight),
                      ),
                      child: Center(
                        child: Text(
                          _dates[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.charcoal,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            // 2. Time Slot Selection
            Text(
              'TIME WINDOW',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),
            ...List.generate(_timeSlots.length, (index) {
              final isSelected = _selectedTimeIndex == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedTimeIndex = index),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.cardWhite : AppColors.cardWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: isSelected ? AppColors.red : AppColors.borderLight, width: isSelected ? 2 : 1),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                        color: isSelected ? AppColors.red : AppColors.textMuted,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _timeSlots[index],
                        style: GoogleFonts.plusJakartaSans(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 24),

            // 3. Pickup Address
            Text(
              'PICKUP ADDRESS',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.red.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.home_work_rounded, color: AppColors.red, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Selected Address', style: TextStyle(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
                        Text(address, style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),

            // 4. Confirm Button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () {
                  ref.read(laundryProvider.notifier).setSchedule(
                        _dates[_selectedDateIndex],
                        _timeSlots[_selectedTimeIndex],
                        address,
                      );
                  ref.read(laundryProvider.notifier).createOrder(widget.orderType);
                  context.push('/laundry/tracking');
                },
                child: Text(
                  widget.orderType == 'subscription'
                      ? 'Confirm Pickup (Free with Plan)'
                      : 'Confirm & Pay ${CurrencyFormatter.format(laundryState.grandTotal)}',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
