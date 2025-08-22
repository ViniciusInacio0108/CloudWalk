import 'package:cloudwalk_teste/features/spending_tracking/data/data.dart';
import 'package:cloudwalk_teste/features/spending_tracking/domain/domain.dart';

class SpendingTrackingRepositoryImpl implements SpendingTrackingRepository {
  final MockedAIAgentService service;

  SpendingTrackingRepositoryImpl({required this.service});

  @override
  Future<UpdateSpendingsInterface> updateCurrentSpendings(String userPrompt, List<SpendingModel> spendings) async {
    final agentResponse = await service.callAgent(userPrompt);

    if (agentResponse.action == null || agentResponse.data == null) {
      throw Exception('Data or Action are null from AI response.');
    }

    final data = SpendingModel.fromData(agentResponse.data!);

    return UpdateSpendingsInterface(action: _mapSpendingAction(agentResponse.action ?? ''), data: data);
  }

  SpendingAction _mapSpendingAction(String action) {
    switch (action.toUpperCase()) {
      case 'CREATE':
        return SpendingAction.CREATE;
      case 'DELETE':
        return SpendingAction.DELETE;
      case 'UPDATE':
        return SpendingAction.UPDATE;
      default:
        throw Exception('Could not map the action $action from the AI response.');
    }
  }
}
