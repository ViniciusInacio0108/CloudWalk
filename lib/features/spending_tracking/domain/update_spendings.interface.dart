import 'package:cloudwalk_teste/features/spending_tracking/domain/spending.model.dart';

enum SpendingAction { UPDATE, CREATE, DELETE }

class UpdateSpendingsInterface {
  SpendingAction action;
  SpendingModel data;

  UpdateSpendingsInterface({
    required this.action,
    required this.data,
  });
}
