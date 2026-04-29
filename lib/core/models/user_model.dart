class UserModel {
  final String id;
  final String name;
  final String email;
  final double salary;
  final double balance;
  final String country;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.salary,
    required this.balance,
    required this.country,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    double? salary,
    double? balance,
    String? country,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      salary: salary ?? this.salary,
      balance: balance ?? this.balance,
      country: country ?? this.country,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}