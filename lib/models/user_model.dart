class UserModel {
  final String id;
  final String name;
  final String email;
  final bool isGuest;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.isGuest,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    bool? isGuest,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      isGuest: isGuest ?? this.isGuest,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'isGuest': isGuest,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      isGuest: map['isGuest'] ?? false,
    );
  }

  factory UserModel.guest() {
    return UserModel(
      id: 'guest_id',
      name: 'Guest User',
      email: 'guest@orbit.com',
      isGuest: true,
    );
  }
}
