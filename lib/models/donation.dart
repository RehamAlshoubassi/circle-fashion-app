//donation clothing types
enum ClothingType {
  shirts,
  pants,
  jackets,
  dresses,
  coats,
  blazers,
  skirts,
  jumpsuits,
}

//clothes condition
enum ClothingCondition { asNew, gentlyUsed, used }

//donation request
class Donation {
  const Donation({
    required this.id,
    required this.donorName,
    required this.phone,
    required this.type,
    required this.condition,
    required this.quantity,
    required this.notes,
    required this.createdAt,
  });

  final String id;
  final String donorName;
  final String phone;
  final ClothingType type;
  final ClothingCondition condition;
  final int quantity;
  final String notes;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
    'id': id,
    'donorName': donorName,
    'phone': phone,
    'type': type.name,
    'condition': condition.name,
    'quantity': quantity,
    'notes': notes,
    'createdAt': createdAt.toIso8601String(),
  };

  factory Donation.fromJson(Map<String, dynamic> json) => Donation(
    id: json['id'] as String,
    donorName: json['donorName'] as String,
    phone: json['phone'] as String? ?? '',
    type: ClothingType.values.byName(json['type'] as String),
    condition: ClothingCondition.values.byName(json['condition'] as String),
    quantity: json['quantity'] as int,
    notes: json['notes'] as String? ?? '',
    createdAt: DateTime.parse(json['createdAt'] as String),
  );
}
