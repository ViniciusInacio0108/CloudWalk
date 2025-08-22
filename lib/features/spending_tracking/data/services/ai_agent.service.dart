import 'package:cloudwalk_teste/features/spending_tracking/data/data.dart';
import 'package:cloudwalk_teste/mocks/prompt.mocks.dart';
import 'package:cloudwalk_teste/mocks/responses.mocks.dart';

class MockedAIAgentService {
  Future<AIAgentAPIResponse> callAgent(String prompt) async {
    // const configPrompt =
    //     'A prompt made for the AI to undestand the business logic and the communication rules with the current spendings state. (here goes the spedings state)';
    // final finalPrompt = '$configPrompt. Based on this, interpret the following user request: $prompt.';

    await Future.delayed(const Duration(seconds: 2));

    Map<String, dynamic> mockResponse = {};

    switch (prompt) {
      case PromptMocks.addPrompt:
        mockResponse = ResponsesMocks.mockedJsonResponse1;
      case PromptMocks.updatePrompt:
        mockResponse = ResponsesMocks.mockedJsonResponse2;
      case PromptMocks.deletePrompt:
        mockResponse = ResponsesMocks.mockedJsonResponse3;
      default:
        throw Exception('Not a prompt mocked for this test');
    }

    return AIAgentAPIResponse.fromMap(mockResponse);
  }
}
