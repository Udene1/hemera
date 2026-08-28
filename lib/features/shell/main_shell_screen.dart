import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/custom_cloche_icon.dart';
import '../../core/widgets/custom_washing_machine_icon.dart';
import '../../providers/providers.dart';

class MainShellScreen extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const MainShellScreen({
    super.key,
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eplanState = ref.watch(eplanProvider);
    final isEPlanMode = eplanState.isEPlanNavigationMode;

    return Scaffold(
      backgroundColor: AppColors.milk,
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.cardWhite,
          border: Border(
            top: BorderSide(color: Color(0xFFF1F3F5), width: 1.2),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: isEPlanMode
                ? _buildEPlanBottomNav(context, ref)
                : _buildStandardCustomerBottomNav(context, ref),
          ),
        ),
      ),
    );
  }

  // Standard Bottom Navigation: 1. Home, 2. E-Chop, 3. Laundry, 4. Account
  Widget _buildStandardCustomerBottomNav(BuildContext context, WidgetRef ref) {
    final currentIndex = navigationShell.currentIndex;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildNavItem(
          index: 0,
          label: 'Home',
          icon: Icons.home_outlined,
          activeIcon: Icons.home_filled,
          isActive: currentIndex == 0,
          onTap: () => navigationShell.goBranch(0),
        ),
        _buildCustomSvgItem(
          index: 1,
          label: 'E-Chop',
          customWidget: CustomClocheIcon(
            size: 24,
            color: currentIndex == 1 ? AppColors.red : AppColors.textMuted,
          ),
          isActive: currentIndex == 1,
          onTap: () => navigationShell.goBranch(1),
        ),
        _buildCustomSvgItem(
          index: 2,
          label: 'Laundry',
          customWidget: CustomWashingMachineIcon(
            size: 24,
            color: currentIndex == 2 ? AppColors.red : AppColors.textMuted,
          ),
          isActive: currentIndex == 2,
          onTap: () => navigationShell.goBranch(2),
        ),
        _buildNavItem(
          index: 3,
          label: 'Account',
          icon: Icons.account_circle_outlined,
          activeIcon: Icons.account_circle,
          isActive: currentIndex == 3,
          onTap: () => navigationShell.goBranch(3),
        ),
      ],
    );
  }

  // E-Plan Bottom Navigation: 1. Home, 2. E-Plan, 3. My Plan, 4. E-Chop
  Widget _buildEPlanBottomNav(BuildContext context, WidgetRef ref) {
    final currentIndex = navigationShell.currentIndex;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildNavItem(
          index: 0,
          label: 'Home',
          icon: Icons.home_outlined,
          activeIcon: Icons.home_filled,
          isActive: currentIndex == 0,
          onTap: () {
            ref.read(eplanProvider.notifier).setNavigationMode(false);
            navigationShell.goBranch(0);
          },
        ),
        _buildNavItem(
          index: 1,
          label: 'E-Plan',
          icon: Icons.calendar_today_outlined,
          activeIcon: Icons.calendar_today_rounded,
          isActive: currentIndex == 1,
          activeColor: AppColors.blue,
          onTap: () => navigationShell.goBranch(1),
        ),
        _buildNavItem(
          index: 2,
          label: 'My Plan',
          icon: Icons.inventory_2_outlined,
          activeIcon: Icons.inventory_2_rounded,
          isActive: currentIndex == 2,
          activeColor: AppColors.blue,
          onTap: () => navigationShell.goBranch(2),
        ),
        _buildCustomSvgItem(
          index: 3,
          label: 'E-Chop',
          customWidget: CustomClocheIcon(
            size: 24,
            color: currentIndex == 3 ? AppColors.red : AppColors.textMuted,
          ),
          isActive: currentIndex == 3,
          onTap: () {
            ref.read(eplanProvider.notifier).setNavigationMode(false);
            navigationShell.goBranch(1); // Standard E-Chop branch
          },
        ),
      ],
    );
  }

  Widget _buildNavItem({
    required int index,
    required String label,
    required IconData icon,
    required IconData activeIcon,
    required bool isActive,
    required VoidCallback onTap,
    Color activeColor = AppColors.red,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isActive ? activeIcon : icon,
            size: 24,
            color: isActive ? activeColor : AppColors.textMuted,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? activeColor : AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomSvgItem({
    required int index,
    required String label,
    required Widget customWidget,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          customWidget,
          const SizedBox(height: 3),
          Text(
            label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? AppColors.red : AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
