import 'package:cloudwalk_teste/features/spending_tracking/data/data.dart';

class SpendingModel {
  String id;
  String name;
  String description;
  DateTime date;
  double amount;

  SpendingModel({
    required this.id,
    required this.name,
    required this.description,
    required this.date,
    required this.amount,
  });

  factory SpendingModel.fromData(SpendingApiModel model) => SpendingModel(
        id: model.id ?? '',
        name: model.name ?? '',
        description: model.description ?? '',
        date: DateTime.tryParse(model.date ?? DateTime.now().toIso8601String()) ?? DateTime.now(),
        amount: model.amount ?? 0.0,
      );
}
