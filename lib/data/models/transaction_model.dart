class TransactionModel {
  final String id;
  final String description;
  final String type;
  final DateTime date;
  final double value;

  TransactionModel({
    required this.id,
    required this.description,
    required this.type,
    required this.date,
    required this.value,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      description: json['description'],
      type: json['type'],
      date: DateTime.parse(json['date']),
      value: json['value'],
    );
  }
}
