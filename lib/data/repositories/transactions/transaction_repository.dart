import 'package:notas/data/models/transaction_model.dart';

abstract class TransactionRepository {
  Future<List<TransactionModel>> findAll();
}
