class InvoiceModel {
  final String id;
  final int number;
  final DateTime date;
  final String employee;
  final String place;
  final double invoiceValue;
  final double limitValue;
  final double acceptedValue;
  final String status;

  InvoiceModel({
    required this.id,
    required this.number,
    required this.date,
    required this.employee,
    required this.place,
    required this.invoiceValue,
    required this.limitValue,
    required this.acceptedValue,
    required this.status,
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      id: json['id'],
      number: json['number'],
      date: DateTime.parse(json['date']),
      employee: json['employee'],
      place: json['place'],
      invoiceValue: json['invoiceValue'],
      limitValue: json['limitValue'],
      acceptedValue: json['acceptedValue'],
      status: json['status'],
    );
  }
}
