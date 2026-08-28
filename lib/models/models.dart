// 1. User Model
class UserModel {
  final String uid;
  final String phone;
  final String name;
  final double walletBalance;
  final String currentState;
  final String currentLga;
  final bool hasBiometrics;

  const UserModel({
    required this.uid,
    required this.phone,
    required this.name,
    this.walletBalance = 50000.0, // Default Demo Balance ₦50,000
    this.currentState = 'FCT - Abuja',
    this.currentLga = 'Abuja Municipal (AMAC)',
    this.hasBiometrics = false,
  });

  UserModel copyWith({
    String? uid,
    String? phone,
    String? name,
    double? walletBalance,
    String? currentState,
    String? currentLga,
    bool? hasBiometrics,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      walletBalance: walletBalance ?? this.walletBalance,
      currentState: currentState ?? this.currentState,
      currentLga: currentLga ?? this.currentLga,
      hasBiometrics: hasBiometrics ?? this.hasBiometrics,
    );
  }
}

// 2. Restaurant Model
class RestaurantModel {
  final String id;
  final String name;
  final String image;
  final String state;
  final String lga;
  final double rating;
  final int deliveryMinutes;
  final bool isOpen;
  final List<String> categories;

  const RestaurantModel({
    required this.id,
    required this.name,
    required this.image,
    required this.state,
    required this.lga,
    required this.rating,
    required this.deliveryMinutes,
    this.isOpen = true,
    required this.categories,
  });
}

// 3. Menu Item Model
class MenuItemModel {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final String name;
  final String description;
  final double price;
  final String image;
  final String category;
  final bool isPopular;
  final bool isNew;
  final int prepMinutes;

  const MenuItemModel({
    required this.id,
    required this.restaurantId,
    required this.restaurantName,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.category,
    this.isPopular = false,
    this.isNew = false,
    this.prepMinutes = 20,
  });
}

// 4. Cart Item Model
class CartItemModel {
  final MenuItemModel item;
  final int quantity;

  const CartItemModel({
    required this.item,
    required this.quantity,
  });

  double get totalPrice => item.price * quantity;

  CartItemModel copyWith({
    MenuItemModel? item,
    int? quantity,
  }) {
    return CartItemModel(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
    );
  }
}

// 5. Laundry Models
class LaundryPlanModel {
  final String id;
  final String name;
  final double price;
  final int durationDays;
  final int maxPickups;
  final List<String> benefits;

  const LaundryPlanModel({
    required this.id,
    required this.name,
    required this.price,
    required this.durationDays,
    required this.maxPickups,
    required this.benefits,
  });
}

class LaundryItemModel {
  final String id;
  final String name;
  final String category; // Men's, Women's, Household
  final double unitPrice;
  final int quantity;

  const LaundryItemModel({
    required this.id,
    required this.name,
    required this.category,
    required this.unitPrice,
    this.quantity = 0,
  });

  LaundryItemModel copyWith({int? quantity}) {
    return LaundryItemModel(
      id: id,
      name: name,
      category: category,
      unitPrice: unitPrice,
      quantity: quantity ?? this.quantity,
    );
  }
}

enum LaundryOrderStatus { requested, pickedUp, washing, ready, delivered }

class LaundryOrderModel {
  final String id;
  final String userId;
  final String type; // 'subscription' or 'payPerOrder'
  final List<LaundryItemModel> items;
  final LaundryOrderStatus status;
  final String pickupDate;
  final String pickupTimeSlot;
  final String address;
  final double totalAmount;
  final DateTime createdAt;

  const LaundryOrderModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.items,
    required this.status,
    required this.pickupDate,
    required this.pickupTimeSlot,
    required this.address,
    required this.totalAmount,
    required this.createdAt,
  });
}

// 6. E-Plan Surprise Meal Model
enum EPlanStatus { active, completed, cancelled }

class EPlanModel {
  final String id;
  final String userId;
  final double lockedAmount;
  final double remainingBalance;
  final int durationDays;
  final DateTime startDate;
  final DateTime endDate;
  final bool lunchWindow; // 12 PM - 2 PM
  final bool dinnerWindow; // 5 PM - 8 PM
  final List<String> excludedProteins;
  final List<String> allergensAndReligious;
  final String notes;
  final EPlanStatus status;
  final List<SurpriseMealDelivery> mealsDelivered;

  const EPlanModel({
    required this.id,
    required this.userId,
    required this.lockedAmount,
    required this.remainingBalance,
    required this.durationDays,
    required this.startDate,
    required this.endDate,
    required this.lunchWindow,
    required this.dinnerWindow,
    required this.excludedProteins,
    required this.allergensAndReligious,
    this.notes = '',
    required this.status,
    this.mealsDelivered = const [],
  });
}

class SurpriseMealDelivery {
  final String id;
  final String mealName;
  final String restaurantName;
  final double cost;
  final DateTime deliveredAt;

  const SurpriseMealDelivery({
    required this.id,
    required this.mealName,
    required this.restaurantName,
    required this.cost,
    required this.deliveredAt,
  });
}
