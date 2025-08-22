// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:collection';

import 'package:flutter/material.dart';

import 'package:cloudwalk_teste/features/spending_tracking/data/data.dart';
import 'package:cloudwalk_teste/features/spending_tracking/domain/domain.dart';

class SpendingTrackingViewModel with ChangeNotifier {
  final SpendingTrackingRepository repository;

  SpendingTrackingViewModel({
    required this.repository,
  });

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void setIsLoadingToTrue() {
    _isLoading = true;
    notifyListeners();
  }

  void setIsLoadingToFalse() {
    _isLoading = false;
    notifyListeners();
  }

  LinkedHashMap<String, SpendingModel> _spendingsById = LinkedHashMap();

  LinkedHashMap<String, SpendingModel> get spendingsById => _spendingsById;

  Future<void> updateSpendingsByPrompt(String userPrompt) async {
    try {
      setIsLoadingToTrue();
      final response = await repository.updateCurrentSpendings(userPrompt, _spendingsById.values.toList());

      switch (response.action) {
        case SpendingAction.CREATE:
          _updateSpending(response.data);
          break;
        case SpendingAction.DELETE:
          _deleteSpending(response.data);
          break;
        case SpendingAction.UPDATE:
          _updateSpending(response.data);
          break;
        default:
          throw Exception('Update operations could not be done. Try again.');
      }
    } catch (e) {
      throw Exception('Unexpected error has happened. Please try again.');
    } finally {
      setIsLoadingToFalse();
    }
  }

  void _updateSpending(SpendingModel data) {
    _spendingsById[data.id] = data;
  }

  void _deleteSpending(SpendingModel data) {
    _spendingsById.remove(data.id);
  }
}
