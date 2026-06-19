class DonorModel {
  final String uid;
  final String name;
  final String email;
  final String bloodGroup;
  final String city;
  final String citySearch;
  final String phone;
  final DateTime joinedAt;

  DonorModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.bloodGroup,
    required this.city,
    required this.phone,
    String? citySearch,
    DateTime? joinedAt,
  }) : citySearch = citySearch ?? city.trim().toLowerCase(),
       joinedAt = joinedAt ?? DateTime.now();

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'bloodGroup': bloodGroup,
      'city': city,
      'citySearch': citySearch,
      'phone': phone,
      'joinedAt': joinedAt.toIso8601String(),
    };
  }

  factory DonorModel.fromMap(Map<String, dynamic> map, String uid) {
    return DonorModel(
      uid: uid,
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      bloodGroup: map['bloodGroup'] ?? '',
      city: map['city'] ?? '',
      citySearch:
          map['citySearch']?.toString() ??
          (map['city']?.toString().toLowerCase() ?? ''),
      phone: map['phone'] ?? '',
      joinedAt: map['joinedAt'] != null
          ? DateTime.tryParse(map['joinedAt']) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
