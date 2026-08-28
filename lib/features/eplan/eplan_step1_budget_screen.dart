import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/providers.dart';

class EPlanStep1BudgetScreen extends ConsumerStatefulWidget {
  const EPlanStep1BudgetScreen({super.key});

  @override
  ConsumerState<EPlanStep1BudgetScreen> createState() => _EPlanStep1BudgetScreenState();
}

class _EPlanStep1BudgetScreenState extends ConsumerState<EPlanStep1BudgetScreen> {
  final _amountController = TextEditingController(text: '25000');
  int _selectedDurationDays = 7; // 7 (1 Week) or 14 (2 Weeks)
  bool _lunchWindow = true; // 12 PM - 2 PM
  bool _dinnerWindow = true; // 5 PM - 8 PM

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.milk,
      appBar: AppBar(
        title: const Text('Step 1 of 3: Budget & Windows'),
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
            // Title
            Text(
              'How much do you want to lock?',
              style: GoogleFonts.playfairDisplay(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Minimum amount is ₦20,000. Funds will be deducted from your Hemera Wallet.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
            ),
            const SizedBox(height: 16),

            // Amount Input
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: Row(
                children: [
                  Text(
                    '₦',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppColors.blue,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.charcoal,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: '25,000',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Duration Selector
            Text(
              'PLAN DURATION',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildDurationCard(
                    title: '1 Week',
                    meals: '~4 to 6 surprise meals',
                    isSelected: _selectedDurationDays == 7,
                    onTap: () => setState(() => _selectedDurationDays = 7),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildDurationCard(
                    title: '2 Weeks',
                    meals: '~8 to 12 surprise meals',
                    isSelected: _selectedDurationDays == 14,
                    onTap: () => setState(() => _selectedDurationDays = 14),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Delivery Surprise Windows
            Text(
              'SURPRISE DELIVERY WINDOWS',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),

            _buildWindowToggle(
              title: 'Lunch Surprise Window',
              time: '12:00 PM – 2:00 PM',
              value: _lunchWindow,
              onChanged: (val) => setState(() => _lunchWindow = val),
            ),
            const SizedBox(height: 10),
            _buildWindowToggle(
              title: 'Dinner Surprise Window',
              time: '5:00 PM – 8:00 PM',
              value: _dinnerWindow,
              onChanged: (val) => setState(() => _dinnerWindow = val),
            ),

            const SizedBox(height: 36),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.blue),
                onPressed: () {
                  final amount = double.tryParse(_amountController.text.replaceAll(',', '')) ?? 25000.0;
                  if (amount < 20000) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Minimum lock amount for E-Plan is ₦20,000')),
                    );
                    return;
                  }
                  ref.read(eplanProvider.notifier).updateBudgetAndDuration(
                        amount,
                        _selectedDurationDays,
                        _lunchWindow,
                        _dinnerWindow,
                      );
                  context.push('/eplan/step2');
                },
                child: const Text('Next: Dietary Exclusions →'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDurationCard({
    required String title,
    required String meals,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blueLight : AppColors.cardWhite,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected ? AppColors.blue : AppColors.borderLight,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: isSelected ? AppColors.blue : AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              meals,
              style: TextStyle(
                fontSize: 11.5,
                color: isSelected ? AppColors.blue : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWindowToggle({
    required String title,
    required String time,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              Text(time, style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
            ],
          ),
          Switch(
            value: value,
            activeColor: AppColors.blue,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
