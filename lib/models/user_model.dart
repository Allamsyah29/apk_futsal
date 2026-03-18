class User {
  final String name;
  final String email;
  final String avatarUrl;

  User({
    required this.name,
    required this.email,
    required this.avatarUrl,
  });
}

// Dummy user untuk contoh
User dummyUser = User(
  name: 'Ahmad Futsal Lovers',
  email: 'ahmad@example.com',
  avatarUrl: 'https://via.placeholder.com/150',
);