import 'package:flutter/material.dart';
import 'package:mizan/core/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../utils/constants.dart';

class UserProvider extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<void> loadUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString(StorageKeys.userData);
      if (userData != null) {
        final json = jsonDecode(userData) as Map<String, dynamic>;
        _user = UserModel(
          id: json['id'],
          name: json['name'],
          email: json['email'],
          salary: json['salary'].toDouble(),
          balance: json['balance'].toDouble(),
          country: json['country'],
          createdAt: DateTime.parse(json['createdAt']),
        );
        notifyListeners();
      }
    } catch (e) {
      debugPrint('❌ Error loading user: $e');
    }
  }

  Future<bool> register(UserModel newUser) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final json = {
        'id': newUser.id,
        'name': newUser.name,
        'email': newUser.email,
        'salary': newUser.salary,
        'balance': newUser.balance,
        'country': newUser.country,
        'createdAt': newUser.createdAt.toIso8601String(),
      };
      await prefs.setString(StorageKeys.userData, jsonEncode(json));
      _user = newUser;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('❌ Error registering: $e');
      return false;
    }
  }

  Future<void> updateUser(UserModel updatedUser) async {
    _user = updatedUser;
    await register(updatedUser); // Re-save
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(StorageKeys.userData);
    _user = null;
    notifyListeners();
  }
}