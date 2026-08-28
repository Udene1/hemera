import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/currency_formatter.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';

class SelectLaundryPlanScreen extends ConsumerWidget {
  const SelectLaundryPlanScreen({super.key});

  final List<LaundryPlanModel> _plans = const [
    LaundryPlanModel(
      id: 'plan_basic',
      name: 'Basic Wash & Fold',
      price: 17000.0,
      durationDays: 30,
      maxPickups: 4,
      benefits: [
        'Up to 30 clothing pieces monthly',
        '4 Scheduled Doorstep Pickups (1 per week)',
        'Standard 48-Hour Turnaround',
        'Free Fabric Softener & Ironing',
      ],
    ),
    LaundryPlanModel(
      id: 'plan_premium',
      name: 'Executive Dry Clean',
      price: 32000.0,
      durationDays: 30,
      maxPickups: 8,
      benefits: [
        'Up to 60 clothing pieces monthly',
        'Suits, Agbada & Delicate fabrics included',
        'Express 24-Hour Delivery available',
        'Stain Treatment & Premium Packaging',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.milk,
      appBar: AppBar(
        title: const Text('Laundry Subscriptions'),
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
            Text(
              'Select a Monthly Plan',
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Save money and enjoy regular doorstep pickups without paying per order.',
              style: TextStyle(fontSize: 13, color: AppColors.textMuted, height: 1.4),
            ),
            const SizedBox(height: 20),

            ..._plans.map((plan) {
              final isPremium = plan.id == 'plan_premium';
              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: isPremium ? AppColors.charcoal : AppColors.cardWhite,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: isPremium ? Colors.transparent : AppColors.borderLight),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isPremium ? 0.15 : 0.03),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          plan.name,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: isPremium ? Colors.white : AppColors.charcoal,
                          ),
                        ),
                        if (isPremium)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppColors.blue,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'MOST POPULAR',
                              style: TextStyle(color: Colors.white, fontSize: 9.5, fontWeight: FontWeight.w800),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${CurrencyFormatter.format(plan.price)} / month',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: isPremium ? Colors.white : AppColors.red,
                      ),
                    ),
                    const Divider(height: 24, color: AppColors.borderLight),
                    ...plan.benefits.map((b) => Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: [
                              Icon(Icons.check_circle_rounded, color: isPremium ? Colors.blue.shade300 : AppColors.forestGreen, size: 16),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  b,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: isPremium ? Colors.grey.shade300 : AppColors.charcoal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isPremium ? AppColors.blue : AppColors.red,
                        ),
                        onPressed: () {
                          ref.read(laundryProvider.notifier).setSubscription(plan);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Subscribed to ${plan.name}!')),
                          );
                          context.pop();
                        },
                        child: const Text('Subscribe Now'),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
