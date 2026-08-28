import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/phone_login_screen.dart';
import '../features/auth/otp_screen.dart';
import '../features/home/main_home_screen.dart';
import '../features/echop/echop_home_screen.dart';
import '../features/echop/location_picker_screen.dart';
import '../features/echop/restaurant_detail_screen.dart';
import '../features/echop/cart_screen.dart';
import '../features/echop/order_tracking_screen.dart';
import '../features/laundry/laundry_landing_screen.dart';
import '../features/laundry/select_laundry_plan_screen.dart';
import '../features/laundry/select_pickup_items_screen.dart';
import '../features/laundry/schedule_pickup_screen.dart';
import '../features/laundry/laundry_tracking_screen.dart';
import '../features/eplan/eplan_landing_screen.dart';
import '../features/eplan/eplan_step1_budget_screen.dart';
import '../features/eplan/eplan_step2_exclusions_screen.dart';
import '../features/eplan/eplan_step3_review_screen.dart';
import '../features/eplan/my_plan_dashboard_screen.dart';
import '../features/wallet/wallet_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/shell/main_shell_screen.dart';
import '../models/models.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      // Auth
      GoRoute(
        path: '/login',
        builder: (context, state) => const PhoneLoginScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) {
          final phone = state.extra as String? ?? '+234 812 345 6789';
          return OtpScreen(phone: phone);
        },
      ),

      // Main Shell Routes (Bottom Navigation Tabs)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShellScreen(navigationShell: navigationShell);
        },
        branches: [
          // Branch 0: Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                builder: (context, state) => const MainHomeScreen(),
              ),
            ],
          ),
          // Branch 1: E-Chop
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/echop',
                builder: (context, state) => const EChopHomeScreen(),
              ),
            ],
          ),
          // Branch 2: Laundry
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/laundry',
                builder: (context, state) => const LaundryLandingScreen(),
              ),
            ],
          ),
          // Branch 3: Profile
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),

      // Sub-routes & Modals
      GoRoute(
        path: '/echop/location-picker',
        builder: (context, state) => const LocationPickerScreen(),
      ),
      GoRoute(
        path: '/echop/restaurant',
        builder: (context, state) {
          final restaurant = state.extra as RestaurantModel;
          return RestaurantDetailScreen(restaurant: restaurant);
        },
      ),
      GoRoute(
        path: '/echop/cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/echop/tracking',
        builder: (context, state) => const EChopOrderTrackingScreen(),
      ),
      GoRoute(
        path: '/laundry/select-plan',
        builder: (context, state) => const SelectLaundryPlanScreen(),
      ),
      GoRoute(
        path: '/laundry/select-items',
        builder: (context, state) {
          final type = state.extra as String? ?? 'payPerOrder';
          return SelectPickupItemsScreen(orderType: type);
        },
      ),
      GoRoute(
        path: '/laundry/schedule',
        builder: (context, state) {
          final type = state.extra as String? ?? 'payPerOrder';
          return SchedulePickupScreen(orderType: type);
        },
      ),
      GoRoute(
        path: '/laundry/tracking',
        builder: (context, state) => const LaundryTrackingScreen(),
      ),
      GoRoute(
        path: '/eplan',
        builder: (context, state) => const EPlanLandingScreen(),
      ),
      GoRoute(
        path: '/eplan/step1',
        builder: (context, state) => const EPlanStep1BudgetScreen(),
      ),
      GoRoute(
        path: '/eplan/step2',
        builder: (context, state) => const EPlanStep2ExclusionsScreen(),
      ),
      GoRoute(
        path: '/eplan/step3',
        builder: (context, state) => const EPlanStep3ReviewScreen(),
      ),
      GoRoute(
        path: '/eplan/my-plan',
        builder: (context, state) => const MyPlanDashboardScreen(),
      ),
      GoRoute(
        path: '/wallet',
        builder: (context, state) => const WalletScreen(),
      ),
    ],
  );
});
