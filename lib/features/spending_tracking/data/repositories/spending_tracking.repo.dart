import 'package:cloudwalk_teste/features/spending_tracking/domain/domain.dart';

abstract class SpendingTrackingRepository {
  Future<UpdateSpendingsInterface> updateCurrentSpendings(String prompt, List<SpendingModel> spendings);
}
