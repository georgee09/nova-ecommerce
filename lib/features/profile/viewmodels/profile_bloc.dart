import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/profile_service.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileService _service;

  ProfileBloc(this._service) : super(ProfileInitial()) {
    on<ProfileLoad>(_onLoad);
    on<ProfileUpdateName>(_onUpdateName);
  }

  Future<void> _onLoad(ProfileLoad event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final user = await _service.fetchProfile();
      emit(ProfileLoaded(user));
    } catch (e) {
      emit(ProfileError('Failed to load profile'));
    }
  }

  Future<void> _onUpdateName(ProfileUpdateName event, Emitter<ProfileState> emit) async {
    final current = state;
    if (current is ProfileLoaded) {
      emit(ProfileLoading());
      try {
        final updated = await _service.updateName(event.name);
        emit(ProfileLoaded(updated));
      } catch (e) {
        emit(ProfileError('Failed to update name'));
      }
    }
  }
}
