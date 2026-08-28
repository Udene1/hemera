import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';

// --- 1. AUTH PROVIDER ---
class AuthState {
  final UserModel? user;
  final bool isAuthenticated;
  final bool isLoading;
  final String? errorMessage;

  const AuthState({
    this.user,
    this.isAuthenticated = true, // Default to true for instant demo capability
    this.isLoading = false,
    this.errorMessage,
  });

  AuthState copyWith({
    UserModel? user,
    bool? isAuthenticated,
    bool? isLoading,
    String? errorMessage,
  }) {
    return AuthState(
      user: user ?? this.user,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier()
      : super(
          const AuthState(
            user: UserModel(
              uid: 'user_001',
              phone: '+234 812 345 6789',
              name: 'Emeka Okafor',
              walletBalance: 65000.0,
              currentState: 'FCT - Abuja',
              currentLga: 'Abuja Municipal (AMAC)',
            ),
            isAuthenticated: true,
          ),
        );

  void loginWithOtp(String phone, String otp) {
    state = state.copyWith(
      isAuthenticated: true,
      user: UserModel(
        uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
        phone: phone,
        name: 'Emeka Okafor',
        walletBalance: 65000.0,
        currentState: state.user?.currentState ?? 'FCT - Abuja',
        currentLga: state.user?.currentLga ?? 'Abuja Municipal (AMAC)',
      ),
    );
  }

  void updateLocation(String stateName, String lga) {
    if (state.user != null) {
      state = state.copyWith(
        user: state.user!.copyWith(currentState: stateName, currentLga: lga),
      );
    }
  }

  void logout() {
    state = const AuthState(user: null, isAuthenticated: false);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

// --- 2. WALLET PROVIDER ---
class WalletState {
  final double availableBalance;
  final double lockedBalance;

  const WalletState({
    required this.availableBalance,
    this.lockedBalance = 0.0,
  });

  double get totalBalance => availableBalance + lockedBalance;

  WalletState copyWith({
    double? availableBalance,
    double? lockedBalance,
  }) {
    return WalletState(
      availableBalance: availableBalance ?? this.availableBalance,
      lockedBalance: lockedBalance ?? this.lockedBalance,
    );
  }
}

class WalletNotifier extends StateNotifier<WalletState> {
  WalletNotifier() : super(const WalletState(availableBalance: 65000.0, lockedBalance: 0.0));

  void fundWallet(double amount) {
    state = state.copyWith(availableBalance: state.availableBalance + amount);
  }

  bool deductForOrder(double amount) {
    if (state.availableBalance >= amount) {
      state = state.copyWith(availableBalance: state.availableBalance - amount);
      return true;
    }
    return false;
  }

  bool lockForEPlan(double amount) {
    if (state.availableBalance >= amount) {
      state = state.copyWith(
        availableBalance: state.availableBalance - amount,
        lockedBalance: state.lockedBalance + amount,
      );
      return true;
    }
    return false;
  }

  void releaseEPlanLock(double remainingLockedAmount) {
    state = state.copyWith(
      availableBalance: state.availableBalance + remainingLockedAmount,
      lockedBalance: (state.lockedBalance - remainingLockedAmount).clamp(0.0, double.infinity),
    );
  }
}

final walletProvider = StateNotifierProvider<WalletNotifier, WalletState>((ref) {
  return WalletNotifier();
});

// --- 3. E-CHOP & RESTAURANT REPOSITORY ---
final sampleRestaurantsProvider = Provider<List<RestaurantModel>>((ref) {
  return const [
    RestaurantModel(
      id: 'rest_mama_titi',
      name: "Mama Titi's Kitchen",
      image: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?auto=format&fit=crop&w=600&q=80',
      state: 'FCT - Abuja',
      lga: 'Abuja Municipal (AMAC)',
      rating: 4.8,
      deliveryMinutes: 20,
      categories: ['Rice Dishes', 'Soups', 'Swallow', 'Proteins'],
    ),
    RestaurantModel(
      id: 'rest_suya_spot',
      name: 'Abuja Suya Spot',
      image: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80',
      state: 'FCT - Abuja',
      lga: 'Abuja Municipal (AMAC)',
      rating: 4.9,
      deliveryMinutes: 15,
      categories: ['Proteins', 'Drinks'],
    ),
    RestaurantModel(
      id: 'rest_buka_joint',
      name: 'Calabar Delight Buka',
      image: 'https://images.unsplash.com/photo-1552566626-52f8b828add9?auto=format&fit=crop&w=600&q=80',
      state: 'FCT - Abuja',
      lga: 'Abuja Municipal (AMAC)',
      rating: 4.7,
      deliveryMinutes: 25,
      categories: ['Soups', 'Swallow', 'Drinks'],
    ),
  ];
});

final sampleMenuItemsProvider = Provider<List<MenuItemModel>>((ref) {
  return const [
    MenuItemModel(
      id: 'item_jollof_1',
      restaurantId: 'rest_mama_titi',
      restaurantName: "Mama Titi's",
      name: 'Party Jollof Rice',
      description: 'Smoky firewood jollof with fried sweet plantain and fresh coleslaw',
      price: 4000.0,
      image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=600&q=80',
      category: 'Rice Dishes',
      isPopular: true,
      prepMinutes: 20,
    ),
    MenuItemModel(
      id: 'item_fried_rice_1',
      restaurantId: 'rest_mama_titi',
      restaurantName: "Mama Titi's",
      name: 'Special Fried Rice & Chicken',
      description: 'Stir-fried savoury rice with shredded liver, veggies and grilled quarter chicken',
      price: 4500.0,
      image: 'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=600&q=80',
      category: 'Rice Dishes',
      isPopular: false,
      isNew: true,
      prepMinutes: 25,
    ),
    MenuItemModel(
      id: 'item_suya_1',
      restaurantId: 'rest_suya_spot',
      restaurantName: 'Suya Spot',
      name: 'Special Beef Suya Platter',
      description: 'Tender spicy suya skewers with sliced onions, cabbage and yaji pepper',
      price: 3500.0,
      image: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80',
      category: 'Proteins',
      isPopular: true,
      prepMinutes: 15,
    ),
    MenuItemModel(
      id: 'item_egusi_1',
      restaurantId: 'rest_buka_joint',
      restaurantName: 'Calabar Delight Buka',
      name: 'Egusi Soup & Pounded Yam',
      description: 'Rich melon seed soup with assorted goat meat, stockfish, and soft pounded yam',
      price: 4800.0,
      image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=600&q=80',
      category: 'Soups',
      isPopular: true,
      prepMinutes: 25,
    ),
  ];
});

// --- 4. CART NOTIFIER ---
class CartState {
  final List<CartItemModel> items;
  final double deliveryFee;
  final double serviceFee;

  const CartState({
    this.items = const [],
    this.deliveryFee = 700.0,
    this.serviceFee = 300.0,
  });

  int get totalCount => items.fold(0, (sum, i) => sum + i.quantity);
  double get subtotal => items.fold(0.0, (sum, i) => sum + i.totalPrice);
  double get grandTotal => items.isEmpty ? 0.0 : subtotal + deliveryFee + serviceFee;

  CartState copyWith({
    List<CartItemModel>? items,
    double? deliveryFee,
    double? serviceFee,
  }) {
    return CartState(
      items: items ?? this.items,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      serviceFee: serviceFee ?? this.serviceFee,
    );
  }
}

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier()
      : super(
          CartState(
            items: [
              // Preloaded initial cart item matching screenshot demo (₦7,700 total)
              const CartItemModel(
                item: MenuItemModel(
                  id: 'item_jollof_1',
                  restaurantId: 'rest_mama_titi',
                  restaurantName: "Mama Titi's",
                  name: 'Party Jollof Rice',
                  description: 'Smoky firewood jollof with fried sweet plantain and fresh coleslaw',
                  price: 4000.0,
                  image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=600&q=80',
                  category: 'Rice Dishes',
                  isPopular: true,
                ),
                quantity: 1,
              ),
              const CartItemModel(
                item: MenuItemModel(
                  id: 'item_suya_1',
                  restaurantId: 'rest_suya_spot',
                  restaurantName: 'Suya Spot',
                  name: 'Special Beef Suya Platter',
                  description: 'Tender spicy suya skewers with yaji pepper',
                  price: 3700.0,
                  image: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=600&q=80',
                  category: 'Proteins',
                ),
                quantity: 1,
              ),
            ],
            deliveryFee: 0.0,
            serviceFee: 0.0,
          ),
        );

  void addItem(MenuItemModel item) {
    final existingIndex = state.items.indexWhere((i) => i.item.id == item.id);
    if (existingIndex >= 0) {
      final updatedList = List<CartItemModel>.from(state.items);
      updatedList[existingIndex] = updatedList[existingIndex].copyWith(
        quantity: updatedList[existingIndex].quantity + 1,
      );
      state = state.copyWith(items: updatedList);
    } else {
      state = state.copyWith(items: [...state.items, CartItemModel(item: item, quantity: 1)]);
    }
  }

  void updateQuantity(String itemId, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(itemId);
      return;
    }
    final updatedList = state.items.map((cartItem) {
      if (cartItem.item.id == itemId) {
        return cartItem.copyWith(quantity: newQuantity);
      }
      return cartItem;
    }).toList();
    state = state.copyWith(items: updatedList);
  }

  void removeItem(String itemId) {
    state = state.copyWith(
      items: state.items.where((i) => i.item.id != itemId).toList(),
    );
  }

  void clearCart() {
    state = state.copyWith(items: []);
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});

// --- 5. LAUNDRY NOTIFIER ---
class LaundryState {
  final LaundryPlanModel? activeSubscription;
  final List<LaundryItemModel> selectedItems;
  final List<LaundryOrderModel> orders;
  final String selectedPickupDate;
  final String selectedTimeSlot;
  final String pickupAddress;

  const LaundryState({
    this.activeSubscription,
    this.selectedItems = const [],
    this.orders = const [],
    this.selectedPickupDate = 'Tomorrow, Aug 28',
    this.selectedTimeSlot = '9:00 AM - 12:00 PM',
    this.pickupAddress = 'Plot 12, Gana Street, Maitama, Abuja',
  });

  int get totalItemCount => selectedItems.fold(0, (sum, i) => sum + i.quantity);
  double get itemsSubtotal => selectedItems.fold(0.0, (sum, i) => sum + (i.unitPrice * i.quantity));
  double get dispatchFee => totalItemCount > 0 ? 1500.0 : 0.0;
  double get grandTotal => activeSubscription != null ? 0.0 : itemsSubtotal + dispatchFee;

  LaundryState copyWith({
    LaundryPlanModel? activeSubscription,
    bool clearSubscription = false,
    List<LaundryItemModel>? selectedItems,
    List<LaundryOrderModel>? orders,
    String? selectedPickupDate,
    String? selectedTimeSlot,
    String? pickupAddress,
  }) {
    return LaundryState(
      activeSubscription: clearSubscription ? null : (activeSubscription ?? this.activeSubscription),
      selectedItems: selectedItems ?? this.selectedItems,
      orders: orders ?? this.orders,
      selectedPickupDate: selectedPickupDate ?? this.selectedPickupDate,
      selectedTimeSlot: selectedTimeSlot ?? this.selectedTimeSlot,
      pickupAddress: pickupAddress ?? this.pickupAddress,
    );
  }
}

class LaundryNotifier extends StateNotifier<LaundryState> {
  LaundryNotifier()
      : super(
          LaundryState(
            activeSubscription: null, // Initial "No Active Plan" state as required
            selectedItems: [
              const LaundryItemModel(id: 'l_shirt', name: 'Shirts & Tops', category: "Men's", unitPrice: 800.0, quantity: 0),
              const LaundryItemModel(id: 'l_trousers', name: 'Trousers & Jeans', category: "Men's", unitPrice: 900.0, quantity: 0),
              const LaundryItemModel(id: 'l_suit', name: '2-Piece Suit', category: "Men's", unitPrice: 3500.0, quantity: 0),
              const LaundryItemModel(id: 'l_dress', name: 'Gown / Dress', category: "Women's", unitPrice: 2000.0, quantity: 0),
              const LaundryItemModel(id: 'l_native', name: 'Native Attire / Agbada', category: "Men's", unitPrice: 3000.0, quantity: 0),
              const LaundryItemModel(id: 'l_bedsheet', name: 'Bedsheet & Duvet', category: "Household", unitPrice: 4000.0, quantity: 0),
            ],
            orders: [],
          ),
        );

  void updateItemQuantity(String id, int delta) {
    final updated = state.selectedItems.map((item) {
      if (item.id == id) {
        final newQty = (item.quantity + delta).clamp(0, 99);
        return item.copyWith(quantity: newQty);
      }
      return item;
    }).toList();
    state = state.copyWith(selectedItems: updated);
  }

  void setSubscription(LaundryPlanModel plan) {
    state = state.copyWith(activeSubscription: plan);
  }

  void setSchedule(String date, String timeSlot, String address) {
    state = state.copyWith(
      selectedPickupDate: date,
      selectedTimeSlot: timeSlot,
      pickupAddress: address,
    );
  }

  void createOrder(String type) {
    final newOrder = LaundryOrderModel(
      id: 'LD-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      userId: 'user_001',
      type: type,
      items: state.selectedItems.where((i) => i.quantity > 0).toList(),
      status: LaundryOrderStatus.requested,
      pickupDate: state.selectedPickupDate,
      pickupTimeSlot: state.selectedTimeSlot,
      address: state.pickupAddress,
      totalAmount: state.grandTotal,
      createdAt: DateTime.now(),
    );

    // Reset item quantities after scheduling
    final resetItems = state.selectedItems.map((i) => i.copyWith(quantity: 0)).toList();

    state = state.copyWith(
      orders: [newOrder, ...state.orders],
      selectedItems: resetItems,
    );
  }
}

final laundryProvider = StateNotifierProvider<LaundryNotifier, LaundryState>((ref) {
  return LaundryNotifier();
});

// --- 6. E-PLAN (SURPRISE MEALS) NOTIFIER ---
class EPlanSetupState {
  final double lockedAmount;
  final int durationDays; // 7 (1 Week) or 14 (2 Weeks)
  final bool lunchWindow; // 12 PM - 2 PM
  final bool dinnerWindow; // 5 PM - 8 PM
  final List<String> excludedProteins;
  final List<String> allergensAndReligious;
  final String customNotes;

  const EPlanSetupState({
    this.lockedAmount = 25000.0,
    this.durationDays = 7,
    this.lunchWindow = true,
    this.dinnerWindow = true,
    this.excludedProteins = const ['Pork'],
    this.allergensAndReligious = const ['Peanuts'],
    this.customNotes = '',
  });

  EPlanSetupState copyWith({
    double? lockedAmount,
    int? durationDays,
    bool? lunchWindow,
    bool? dinnerWindow,
    List<String>? excludedProteins,
    List<String>? allergensAndReligious,
    String? customNotes,
  }) {
    return EPlanSetupState(
      lockedAmount: lockedAmount ?? this.lockedAmount,
      durationDays: durationDays ?? this.durationDays,
      lunchWindow: lunchWindow ?? this.lunchWindow,
      dinnerWindow: dinnerWindow ?? this.dinnerWindow,
      excludedProteins: excludedProteins ?? this.excludedProteins,
      allergensAndReligious: allergensAndReligious ?? this.allergensAndReligious,
      customNotes: customNotes ?? this.customNotes,
    );
  }
}

class EPlanState {
  final EPlanModel? activePlan;
  final EPlanSetupState setupForm;
  final bool isEPlanNavigationMode;

  const EPlanState({
    this.activePlan,
    this.setupForm = const EPlanSetupState(),
    this.isEPlanNavigationMode = false,
  });

  EPlanState copyWith({
    EPlanModel? activePlan,
    bool clearActivePlan = false,
    EPlanSetupState? setupForm,
    bool? isEPlanNavigationMode,
  }) {
    return EPlanState(
      activePlan: clearActivePlan ? null : (activePlan ?? this.activePlan),
      setupForm: setupForm ?? this.setupForm,
      isEPlanNavigationMode: isEPlanNavigationMode ?? this.isEPlanNavigationMode,
    );
  }
}

class EPlanNotifier extends StateNotifier<EPlanState> {
  EPlanNotifier() : super(const EPlanState());

  void setNavigationMode(bool isEPlan) {
    state = state.copyWith(isEPlanNavigationMode: isEPlan);
  }

  void updateBudgetAndDuration(double amount, int durationDays, bool lunch, bool dinner) {
    state = state.copyWith(
      setupForm: state.setupForm.copyWith(
        lockedAmount: amount,
        durationDays: durationDays,
        lunchWindow: lunch,
        dinnerWindow: dinner,
      ),
    );
  }

  void toggleProteinExclusion(String protein) {
    final list = List<String>.from(state.setupForm.excludedProteins);
    if (list.contains(protein)) {
      list.remove(protein);
    } else {
      list.add(protein);
    }
    state = state.copyWith(setupForm: state.setupForm.copyWith(excludedProteins: list));
  }

  void toggleAllergen(String allergen) {
    final list = List<String>.from(state.setupForm.allergensAndReligious);
    if (list.contains(allergen)) {
      list.remove(allergen);
    } else {
      list.add(allergen);
    }
    state = state.copyWith(setupForm: state.setupForm.copyWith(allergensAndReligious: list));
  }

  void setNotes(String notes) {
    state = state.copyWith(setupForm: state.setupForm.copyWith(customNotes: notes));
  }

  void activatePlan() {
    final form = state.setupForm;
    final now = DateTime.now();
    final newPlan = EPlanModel(
      id: 'EPLAN-${now.millisecondsSinceEpoch.toString().substring(7)}',
      userId: 'user_001',
      lockedAmount: form.lockedAmount,
      remainingBalance: form.lockedAmount,
      durationDays: form.durationDays,
      startDate: now,
      endDate: now.add(Duration(days: form.durationDays)),
      lunchWindow: form.lunchWindow,
      dinnerWindow: form.dinnerWindow,
      excludedProteins: form.excludedProteins,
      allergensAndReligious: form.allergensAndReligious,
      notes: form.customNotes,
      status: EPlanStatus.active,
      mealsDelivered: [
        SurpriseMealDelivery(
          id: 'meal_1',
          mealName: 'Smoky Firewood Jollof & Grilled Turkey',
          restaurantName: "Mama Titi's Kitchen",
          cost: 4500.0,
          deliveredAt: DateTime.now().subtract(const Duration(hours: 4)),
        ),
      ],
    );

    state = state.copyWith(
      activePlan: newPlan,
      isEPlanNavigationMode: true,
    );
  }

  void cancelPlan() {
    state = state.copyWith(clearActivePlan: true, isEPlanNavigationMode: false);
  }
}

final eplanProvider = StateNotifierProvider<EPlanNotifier, EPlanState>((ref) {
  return EPlanNotifier();
});
