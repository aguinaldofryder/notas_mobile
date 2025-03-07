import 'package:notas/data/models/invoice_model.dart';

abstract class InvoiceRepository {
  Future<List<InvoiceModel>> findAll();
}