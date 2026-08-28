import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/currency_formatter.dart';
import '../../providers/providers.dart';

class EPlanStep3ReviewScreen extends ConsumerWidget {
  const EPlanStep3ReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eplanState = ref.watch(eplanProvider);
    final walletState = ref.watch(walletProvider);
    final form = eplanState.setupForm;

    final estMeals = form.durationDays == 7 ? '4 - 6 Surprise Meals' : '8 - 12 Surprise Meals';

    return Scaffold(
      backgroundColor: AppColors.milk,
      appBar: AppBar(
        title: const Text('Step 3 of 3: Review & Lock'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Wallet Lock Notice
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.blue.withOpacity(0.08),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.blue.withOpacity(0.3)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lock_rounded, color: AppColors.blue, size: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Important: Wallet Lock Policy',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.blue,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'When activated, ${CurrencyFormatter.format(form.lockedAmount)} is locked strictly for automated surprise meal deliveries and cannot be spent on normal cart orders until your plan ends.',
                          style: TextStyle(fontSize: 12, color: Colors.blue.shade900, height: 1.35),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Plan Summary Card
            Text(
              'PLAN CONFIGURATION SUMMARY',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Column(
                children: [
                  _buildSummaryRow('Locked Budget', CurrencyFormatter.format(form.lockedAmount), isBold: true),
                  const Divider(height: 20, color: AppColors.borderLight),
                  _buildSummaryRow('Duration', '${form.durationDays == 7 ? "1 Week" : "2 Weeks"} ($estMeals)'),
                  const Divider(height: 20, color: AppColors.borderLight),
                  _buildSummaryRow(
                    'Active Windows',
                    '${form.lunchWindow ? "Lunch (12-2 PM) " : ""}${form.dinnerWindow ? "Dinner (5-8 PM)" : ""}',
                  ),
                  const Divider(height: 20, color: AppColors.borderLight),
                  _buildSummaryRow(
                    'Excluded Proteins',
                    form.excludedProteins.isEmpty ? 'None' : form.excludedProteins.join(', '),
                  ),
                  const Divider(height: 20, color: AppColors.borderLight),
                  _buildSummaryRow(
                    'Allergens',
                    form.allergensAndReligious.isEmpty ? 'None' : form.allergensAndReligious.join(', '),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Payment Source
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
                    decoration: BoxDecoration(color: AppColors.charcoal, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.account_balance_wallet_rounded, color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Payment Source', style: TextStyle(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
                        Text('Hemera Wallet (${CurrencyFormatter.format(walletState.availableBalance)} available)',
                            style: GoogleFonts.plusJakartaSans(fontSize: 13.5, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),

            // Big Red Button: "Lock ₦XX,XXX & Activate"
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  final locked = ref.read(walletProvider.notifier).lockForEPlan(form.lockedAmount);
                  if (locked) {
                    ref.read(eplanProvider.notifier).activatePlan();
                    context.push('/eplan/my-plan');
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Insufficient Hemera Wallet balance. Please fund your wallet.')),
                    );
                  }
                },
                child: Text(
                  'Lock ${CurrencyFormatter.format(form.lockedAmount)} & Activate Plan',
                  style: GoogleFonts.plusJakartaSans(fontSize: 14.5, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w500,
            color: isBold ? AppColors.charcoal : AppColors.textMuted,
          ),
        ),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: GoogleFonts.plusJakartaSans(
              fontSize: isBold ? 16 : 13,
              fontWeight: isBold ? FontWeight.w800 : FontWeight.w700,
              color: isBold ? AppColors.blue : AppColors.charcoal,
            ),
          ),
        ),
      ],
    );
  }
}
