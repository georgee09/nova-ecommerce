import 'package:flutter/material.dart';

import '../models/user_model.dart';

class ProfileAvatar extends StatelessWidget {
  final UserModel user;
  final double radius;

  const ProfileAvatar({Key? key, required this.user, this.radius = 40}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (user.avatarUrl != null) {
      return CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(user.avatarUrl!),
      );
    }

    final initials = user.name.split(' ').map((s) => s.isNotEmpty ? s[0] : '').take(2).join();
    return CircleAvatar(
      radius: radius,
      backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
      child: Text(initials, style: TextStyle(fontSize: radius * 0.5)),
    );
  }
}
