abstract class ProfileEvent {}

class ProfileLoad extends ProfileEvent {}

class ProfileUpdateName extends ProfileEvent {
  final String name;
  ProfileUpdateName(this.name);
}
