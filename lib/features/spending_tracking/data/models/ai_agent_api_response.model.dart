import 'dart:convert';

import 'package:cloudwalk_teste/features/spending_tracking/data/data.dart';

class AIAgentAPIResponse {
  String? action;
  SpendingApiModel? data;

  AIAgentAPIResponse({
    required this.action,
    required this.data,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'data': data?.toMap(),
    };
  }

  factory AIAgentAPIResponse.fromMap(Map<String, dynamic> map) {
    return AIAgentAPIResponse(
      action: map['action'] != null ? map['action'] as String : null,
      data: map['data'] != null ? SpendingApiModel.fromMap(map['data'] as Map<String, dynamic>) : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory AIAgentAPIResponse.fromJson(String source) =>
      AIAgentAPIResponse.fromMap(json.decode(source) as Map<String, dynamic>);
}
