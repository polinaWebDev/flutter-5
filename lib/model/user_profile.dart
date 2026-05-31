typedef JsonMap = Map<String, dynamic>;

//данные профиля, которые вводит и сохраняет пользователь
class UserProfile {
  final String name;
  final String email;
  final String phone;
  final String city;

  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
  });

  factory UserProfile.empty() => const UserProfile(name: '', email: '', phone: '', city: '');

  factory UserProfile.fromJson(JsonMap json) => UserProfile(
    name: json['name'] as String? ?? '',
    email: json['email'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    city: json['city'] as String? ?? '',
  );

  JsonMap toJson() => {'name': name, 'email': email, 'phone': phone, 'city': city};

  UserProfile copyWith({String? name, String? email, String? phone, String? city}) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      city: city ?? this.city,
    );
  }
}
