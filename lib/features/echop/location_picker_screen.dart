import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/nigerian_locations.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/providers.dart';

class LocationPickerScreen extends ConsumerStatefulWidget {
  const LocationPickerScreen({super.key});

  @override
  ConsumerState<LocationPickerScreen> createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends ConsumerState<LocationPickerScreen> {
  late String _selectedState;
  late String _selectedLga;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authProvider).user;
    _selectedState = user?.currentState ?? 'FCT - Abuja';
    final lgas = NigerianLocations.getLgas(_selectedState);
    _selectedLga = lgas.isNotEmpty ? (user?.currentLga ?? lgas.first) : 'Abuja Municipal (AMAC)';
  }

  @override
  Widget build(BuildContext context) {
    final availableLgas = NigerianLocations.getLgas(_selectedState);

    return Scaffold(
      backgroundColor: AppColors.milk,
      appBar: AppBar(
        title: const Text('Select Delivery Location'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Where are you ordering from?',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.charcoal,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'We use your location to show available food partners and accurate delivery times.',
                style: TextStyle(
                  fontSize: 13.5,
                  color: AppColors.textMuted,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 28),

              // State Dropdown
              Text(
                'STATE',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                  color: AppColors.charcoal,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedState,
                    isExpanded: true,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.charcoal),
                    items: NigerianLocations.states.map((st) {
                      return DropdownMenuItem(
                        value: st,
                        child: Text(
                          st,
                          style: GoogleFonts.plusJakartaSans(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: AppColors.charcoal,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (newVal) {
                      if (newVal != null) {
                        setState(() {
                          _selectedState = newVal;
                          final newLgas = NigerianLocations.getLgas(newVal);
                          _selectedLga = newLgas.isNotEmpty ? newLgas.first : '';
                        });
                      }
                    },
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // LGA Dropdown
              Text(
                'LOCAL GOVERNMENT AREA (LGA) / DISTRICT',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.6,
                  color: AppColors.charcoal,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderLight),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedLga,
                    isExpanded: true,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.charcoal),
                    items: availableLgas.map((lga) {
                      return DropdownMenuItem(
                        value: lga,
                        child: Text(
                          lga,
                          style: GoogleFonts.plusJakartaSans(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: AppColors.charcoal,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (newVal) {
                      if (newVal != null) {
                        setState(() => _selectedLga = newVal);
                      }
                    },
                  ),
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(authProvider.notifier).updateLocation(_selectedState, _selectedLga);
                    context.pop();
                  },
                  child: const Text('Continue to E-Chop'),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
