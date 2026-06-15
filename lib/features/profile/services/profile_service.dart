import 'dart:async';

import '../models/user_model.dart';

class ProfileService {
  Future<UserModel> fetchProfile() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return UserModel.mock();
  }

  Future<UserModel> updateName(String name) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final u = UserModel(
      id: 'u_1',
      name: name,
      email: 'jane.doe@example.com',
      avatarUrl: null,
    );
    return u;
  }
}
