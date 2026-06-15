class UserModel {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
  });

  factory UserModel.mock() {
    return const UserModel(
      id: 'u_1',
      name: 'Jane Doe',
      email: 'jane.doe@example.com',
      avatarUrl: null,
    );
  }
}
