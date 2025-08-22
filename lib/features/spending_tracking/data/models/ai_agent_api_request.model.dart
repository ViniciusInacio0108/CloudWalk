import 'dart:convert';

import 'package:cloudwalk_teste/features/spending_tracking/data/data.dart';

class AiAgentApiRequestModel {
  String prompt;
  List<SpendingApiModel> currentSpendings;

  AiAgentApiRequestModel({
    required this.prompt,
    required this.currentSpendings,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prompt': prompt,
      'currentSpendings': currentSpendings.map((x) => x.toMap()).toList(),
    };
  }

  factory AiAgentApiRequestModel.fromMap(Map<String, dynamic> map) {
    return AiAgentApiRequestModel(
      prompt: map['prompt'] as String,
      currentSpendings: List<SpendingApiModel>.from(
        (map['currentSpendings'] as List<int>).map<SpendingApiModel>(
          (x) => SpendingApiModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory AiAgentApiRequestModel.fromJson(String source) =>
      AiAgentApiRequestModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
