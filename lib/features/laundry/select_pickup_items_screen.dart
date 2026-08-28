import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/currency_formatter.dart';
import '../../providers/providers.dart';

class SelectPickupItemsScreen extends ConsumerStatefulWidget {
  final String orderType; // 'subscription' or 'payPerOrder'
  const SelectPickupItemsScreen({super.key, required this.orderType});

  @override
  ConsumerState<SelectPickupItemsScreen> createState() => _SelectPickupItemsScreenState();
}

class _SelectPickupItemsScreenState extends ConsumerState<SelectPickupItemsScreen> {
  String _selectedCategory = "Men's";
  final List<String> _categories = ["Men's", "Women's", "Household"];

  @override
  Widget build(BuildContext context) {
    final laundryState = ref.watch(laundryProvider);
    final filteredItems = laundryState.selectedItems.where((i) => i.category == _selectedCategory).toList();
    final isSubscription = widget.orderType == 'subscription';

    return Scaffold(
      backgroundColor: AppColors.milk,
      appBar: AppBar(
        title: Text(isSubscription ? 'Select Items (My Plan)' : 'Select Items to Pick Up'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          // 1. Category Switcher
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: AppColors.cardWhite,
            child: Row(
              children: _categories.map((cat) {
                final isSelected = _selectedCategory == cat;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: ChoiceChip(
                      label: Center(child: Text(cat)),
                      selected: isSelected,
                      selectedColor: AppColors.charcoal,
                      backgroundColor: AppColors.milk,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : AppColors.charcoal,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                      onSelected: (val) {
                        if (val) setState(() => _selectedCategory = cat);
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          // 2. Items List with Steppers
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: filteredItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return Container(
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
                          color: AppColors.milk,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.checkroom_rounded, color: AppColors.charcoal, size: 24),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.name,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.charcoal,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              isSubscription ? 'Covered by Plan' : CurrencyFormatter.format(item.unitPrice),
                              style: TextStyle(
                                fontSize: 12.5,
                                color: isSubscription ? AppColors.forestGreen : AppColors.textMuted,
                                fontWeight: isSubscription ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Stepper
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.inputBg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove, size: 16),
                              onPressed: () {
                                ref.read(laundryProvider.notifier).updateItemQuantity(item.id, -1);
                              },
                            ),
                            Text(
                              '${item.quantity}',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.add, size: 16),
                              onPressed: () {
                                ref.read(laundryProvider.notifier).updateItemQuantity(item.id, 1);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // 3. Bottom Checkout Bar
          Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              color: AppColors.cardWhite,
              border: Border(top: BorderSide(color: AppColors.borderLight)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${laundryState.totalItemCount} Items Selected',
                        style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, fontSize: 13),
                      ),
                      Text(
                        isSubscription ? 'Plan Pickup (₦0)' : 'Est. ${CurrencyFormatter.format(laundryState.grandTotal)}',
                        style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.red),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: laundryState.totalItemCount == 0
                          ? null
                          : () {
                              context.push('/laundry/schedule', extra: widget.orderType);
                            },
                      child: const Text('Continue to Schedule Pickup'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
