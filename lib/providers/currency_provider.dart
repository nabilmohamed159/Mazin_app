import 'package:flutter/material.dart';
import 'package:mizan/core/models/installment_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../utils/constants.dart';

class InstallmentProvider extends ChangeNotifier {
  List<Installment> _installments = [];
  List<Installment> get installments => _installments;

  Future<void> loadInstallments() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getStringList(StorageKeys.installments) ?? [];
      _installments = data.map((e) {
        final json = jsonDecode(e) as Map<String, dynamic>;
        return Installment(
          id: json['id'],
          title: json['title'],
          amount: json['amount'].toDouble(),
          dueDate: DateTime.parse(json['dueDate']),
          isPaid: json['isPaid'],
          notes: json['notes'],
        );
      }).toList();
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error loading installments: $e');
    }
  }

  Future<void> _saveInstallments() async {
    final prefs = await SharedPreferences.getInstance();
    final data = _installments.map((i) => jsonEncode({
      'id': i.id,
      'title': i.title,
      'amount': i.amount,
      'dueDate': i.dueDate.toIso8601String(),
      'isPaid': i.isPaid,
      'notes': i.notes,
    })).toList();
    await prefs.setStringList(StorageKeys.installments, data);
  }

  Future<void> addInstallment(Installment installment) async {
    _installments.add(installment);
    await _saveInstallments();
    notifyListeners();
  }

  Future<void> togglePaid(String id) async {
    final index = _installments.indexWhere((i) => i.id == id);
    if (index != -1) {
      _installments[index] = _installments[index].copyWith(isPaid: !_installments[index].isPaid);
      await _saveInstallments();
      notifyListeners();
    }
  }

  Future<void> deleteInstallment(String id) async {
    _installments.removeWhere((i) => i.id == id);
    await _saveInstallments();
    notifyListeners();
  }
}