import 'package:cloudwalk_teste/features/spending_tracking/data/data.dart';
import 'package:get_it/get_it.dart';

import '../features/spending_tracking/spending_tracking.dart';

class DependencyInjectionGI {
  static GetIt instance = GetIt.I;

  static void registerGeItClasses() {
    GetIt.I.registerLazySingleton<SpendingTrackingViewModel>(
      () => SpendingTrackingViewModel(
        repository: SpendingTrackingRepositoryImpl(
          service: MockedAIAgentService(),
        ),
      ),
    );
  }
}
