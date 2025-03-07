import 'dart:io';

import 'package:dio/dio.dart';
import 'package:notas/data/models/transaction_model.dart';
import 'package:notas/data/repositories/transactions/transaction_repository.dart';

class RestTransactionRepository implements TransactionRepository {
  final Dio dio ;

  RestTransactionRepository({
    required this.dio,
  });

  @override
  Future<List<TransactionModel>> findAll() async {
    try {
      final response = await dio.get("https://notas.api.publitechsistemas.com.br/transactions");

      if(response.statusCode == HttpStatus.ok) {
        final List<dynamic> data = response.data;
        return data.map((e) => TransactionModel.fromJson(e)).toList();
      } else {
        throw Exception("Erro ao buscar transações");
      }
    } catch(e) {
      throw Exception("Erro ao buscar transações");
    }
  }
}
