import 'package:flutter/foundation.dart';
import 'package:notas/data/models/create_invoice_model.dart';
import 'package:notas/data/models/invoice_model.dart';
import 'package:notas/utils/result.dart';

abstract class InvoiceRepository extends ChangeNotifier {
  Future<Result<List<InvoiceModel>>> findAll();
  Future<Result<String>> create(CreateInvoiceModel invoice);
}
