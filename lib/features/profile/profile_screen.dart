import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/providers.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    return Scaffold(
      backgroundColor: AppColors.milk,
      appBar: AppBar(title: const Text('My Account')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            // User Avatar Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppColors.red.withOpacity(0.12),
                    child: Text(
                      user?.name.substring(0, 1) ?? 'E',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppColors.red,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user?.name ?? 'Emeka Okafor',
                          style: GoogleFonts.playfairDisplay(fontSize: 19, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 2),
                        Text(user?.phone ?? '+234 812 345 6789', style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.forestGreen.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '${user?.currentLga ?? "AMAC"}, ${user?.currentState ?? "Abuja"}',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.forestGreen,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Settings Items
            _buildSettingTile(
              icon: Icons.account_balance_wallet_outlined,
              title: 'Hemera Wallet',
              subtitle: 'Manage cards, transfers & balance',
              onTap: () => context.push('/wallet'),
            ),
            _buildSettingTile(
              icon: Icons.location_on_outlined,
              title: 'Delivery Addresses & Locations',
              subtitle: 'Change your active State & LGA',
              onTap: () => context.push('/echop/location-picker'),
            ),
            _buildSettingTile(
              icon: Icons.bolt_outlined,
              title: 'E-Plan Surprise Settings',
              subtitle: 'Adjust dietary exclusions & meal times',
              onTap: () => context.push('/eplan'),
            ),
            _buildSettingTile(
              icon: Icons.notifications_none_rounded,
              title: 'Notifications & Alerts',
              subtitle: 'SMS, push notifications & WhatsApp',
              onTap: () {},
            ),
            _buildSettingTile(
              icon: Icons.help_outline_rounded,
              title: 'Support & FAQs',
              subtitle: '24/7 customer concierge in Nigeria',
              onTap: () {},
            ),

            const SizedBox(height: 24),

            // Logout
            TextButton.icon(
              icon: const Icon(Icons.logout_rounded, color: AppColors.red),
              label: const Text('Log Out', style: TextStyle(color: AppColors.red, fontWeight: FontWeight.w700)),
              onPressed: () {
                ref.read(authProvider.notifier).logout();
                context.go('/login');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: AppColors.milk, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: AppColors.charcoal, size: 20),
        ),
        title: Text(title, style: GoogleFonts.plusJakartaSans(fontSize: 13.5, fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 11.5, color: AppColors.textMuted)),
        trailing: const Icon(Icons.chevron_right, size: 20, color: AppColors.textMuted),
        onTap: onTap,
      ),
    );
  }
}
