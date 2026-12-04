/// Model data untuk entitas Pengguna dari JSONPlaceholder API.
class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.username = '',
    this.phone = '',
    this.website = '',
  });

  /// Mengonversi objek JSON menjadi instance [User].
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: (json['name'] as String?) ?? '',
      username: (json['username'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      phone: (json['phone'] as String?) ?? '',
      website: (json['website'] as String?) ?? '',
    );
  }
}
