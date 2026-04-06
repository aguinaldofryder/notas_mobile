import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notas/data/models/create_invoice_model.dart';
import 'package:notas/data/repositories/invoices/invoice_repository.dart';
import 'package:notas/utils/command.dart';
import 'package:notas/utils/result.dart';

class InvoiceViewModel extends ChangeNotifier {
  TextEditingController numberController = TextEditingController();
  TextEditingController seriesController = TextEditingController(text: '1');
  TextEditingController dateController = TextEditingController(text: DateTime.now().toString());
  TextEditingController valueController = TextEditingController();
  TextEditingController placeController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  TextEditingController kmController = TextEditingController();

  final FocusNode numberFocusNode = FocusNode();
  final FocusNode seriesFocusNode = FocusNode();
  final FocusNode dateFocusNode = FocusNode();
  final FocusNode valueFocusNode = FocusNode();
  final FocusNode placeFocusNode = FocusNode();
  final FocusNode categoryFocusNode = FocusNode();
  final FocusNode noteFocusNode = FocusNode();
  final FocusNode kmFocusNode = FocusNode();


  final InvoiceRepository repository;
  late Command0<void> save;

  InvoiceViewModel(this.repository) {
    save = Command0(_save);
  }

  Future<Result<void>> _save() async {
    final invoice = CreateInvoiceModel(
      date: DateFormat('dd/MM/yyyy').parse(dateController.text),
      number: int.parse(numberController.text),
      series: int.parse(seriesController.text),
      invoiceValue: double.parse(valueController.text),
      placeId: placeController.text,
      note: noteController.text,
      vehicleKm: int.parse(kmController.text),
      items: List.empty(),
    );

    final id = await repository.create(invoice);

    return id;
  }
}
