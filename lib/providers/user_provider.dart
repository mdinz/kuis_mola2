import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/user_service.dart';

/// Status state aplikasi untuk pemuatan daftar pengguna.
enum UserState { initial, loading, loaded, error }

/// Provider yang mengelola state daftar pengguna (loading, loaded, error).
class UserProvider extends ChangeNotifier {
  final UserService _userService;

  UserProvider({UserService? userService})
      : _userService = userService ?? UserService();

  UserState _state = UserState.initial;
  List<User> _users = [];
  String _errorMessage = '';

  UserState get state => _state;
  List<User> get users => _users;
  String get errorMessage => _errorMessage;
  bool get isLoading => _state == UserState.loading;

  /// Mengambil data pengguna dari [UserService] dan memperbarui listener.
  Future<void> fetchUsers() async {
    _state = UserState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _users = await _userService.getUsers();
      _state = UserState.loaded;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = UserState.error;
    }

    notifyListeners();
  }
}
