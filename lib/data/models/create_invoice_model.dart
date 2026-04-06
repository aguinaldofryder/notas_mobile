class CreateInvoiceModel {
  final DateTime date;
  final int number;
  final int series;
  final String? accessKey;
  final String placeId;
  final int vehicleKm;
  final double invoiceValue;
  final String? note;
  final String? qrCode;
  final List<CreateInvoiceItemModel> items;

  CreateInvoiceModel({
    required this.date,
    required this.number,
    required this.series,
    this.accessKey,
    required this.placeId,
    required this.vehicleKm,
    required this.invoiceValue,
    this.note,
    this.qrCode,
    required this.items,
  });

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'number': number,
      'series': series,
      'accessKey': accessKey,
      'placeId': placeId,
      'vehicleKm': vehicleKm,
      'invoiceValue': invoiceValue,
      'note': note,
      'qrCode': qrCode,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}

class CreateInvoiceItemModel {
  final String categoryId;
  final double quantity;
  final double totalValue;

  CreateInvoiceItemModel({
    required this.categoryId,
    required this.quantity,
    required this.totalValue,
  });

  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'quantity': quantity,
      'totalValue': totalValue,
    };
  }
}
