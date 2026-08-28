import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/providers.dart';

class EPlanStep2ExclusionsScreen extends ConsumerWidget {
  const EPlanStep2ExclusionsScreen({super.key});

  final List<String> _proteinOptions = const [
    'Pork',
    'Beef',
    'Chicken',
    'Fish',
    'Shellfish',
    'Lamb / Goat',
    'Offal (Shaki/Roundabout)',
    'No Meat (Strict Veg)',
  ];

  final List<String> _allergenOptions = const [
    'Peanuts / Groundnuts',
    'Gluten / Wheat',
    'Dairy / Milk',
    'Onions',
    'Very Spicy Pepper',
    'Alcohol-based',
    'Halal Only',
    'Kosher Only',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eplanState = ref.watch(eplanProvider);
    final form = eplanState.setupForm;

    return Scaffold(
      backgroundColor: AppColors.milk,
      appBar: AppBar(
        title: const Text('Step 2 of 3: Dietary Rules'),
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
            Text(
              'What should we NEVER send you?',
              style: GoogleFonts.playfairDisplay(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Hemera’s surprise algorithm strictly excludes these items from all partner orders.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
            ),
            const SizedBox(height: 20),

            // 1. Proteins to Exclude
            Text(
              'PROTEINS TO EXCLUDE',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _proteinOptions.map((protein) {
                final isExcluded = form.excludedProteins.contains(protein);
                return FilterChip(
                  label: Text(protein),
                  selected: isExcluded,
                  selectedColor: AppColors.red.withOpacity(0.12),
                  checkmarkColor: AppColors.red,
                  backgroundColor: AppColors.cardWhite,
                  labelStyle: TextStyle(
                    color: isExcluded ? AppColors.red : AppColors.charcoal,
                    fontWeight: isExcluded ? FontWeight.w800 : FontWeight.w500,
                    fontSize: 12.5,
                  ),
                  side: BorderSide(
                    color: isExcluded ? AppColors.red : AppColors.borderLight,
                    width: isExcluded ? 1.5 : 1,
                  ),
                  onSelected: (_) {
                    ref.read(eplanProvider.notifier).toggleProteinExclusion(protein);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // 2. Allergens & Religious Rules
            Text(
              'ALLERGENS & RELIGIOUS RESTRICTIONS',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _allergenOptions.map((allergen) {
                final isSelected = form.allergensAndReligious.contains(allergen);
                return FilterChip(
                  label: Text(allergen),
                  selected: isSelected,
                  selectedColor: AppColors.blue.withOpacity(0.12),
                  checkmarkColor: AppColors.blue,
                  backgroundColor: AppColors.cardWhite,
                  labelStyle: TextStyle(
                    color: isSelected ? AppColors.blue : AppColors.charcoal,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                    fontSize: 12.5,
                  ),
                  side: BorderSide(
                    color: isSelected ? AppColors.blue : AppColors.borderLight,
                    width: isSelected ? 1.5 : 1,
                  ),
                  onSelected: (_) {
                    ref.read(eplanProvider.notifier).toggleAllergen(allergen);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            // 3. Custom Dietary Notes
            Text(
              'ADDITIONAL PREFERENCES / NOTES (OPTIONAL)',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.cardWhite,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderLight),
              ),
              child: TextField(
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'e.g. Prefer extra plantain over coleslaw, mild spice on rice...',
                  border: InputBorder.none,
                ),
                onChanged: (val) {
                  ref.read(eplanProvider.notifier).setNotes(val);
                },
              ),
            ),

            const SizedBox(height: 36),

            // Next Button
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.blue),
                onPressed: () => context.push('/eplan/step3'),
                child: const Text('Next: Review & Lock Budget →'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
