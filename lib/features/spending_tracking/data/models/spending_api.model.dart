import 'dart:convert';

class SpendingApiModel {
  String? id;
  String? name;
  String? description;
  String? date;
  double? amount;

  SpendingApiModel({
    this.id,
    this.name,
    this.description,
    this.date,
    this.amount,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'date': date,
      'amount': amount,
    };
  }

  factory SpendingApiModel.fromMap(Map<String, dynamic> map) {
    return SpendingApiModel(
      id: map['id'] != null ? map['id'] as String : null,
      name: map['name'] != null ? map['name'] as String : null,
      description: map['description'] != null ? map['description'] as String : null,
      date: map['date'] != null ? map['date'] as String : null,
      amount: map['amount'] != null ? map['amount'] as double : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory SpendingApiModel.fromJson(String source) =>
      SpendingApiModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
