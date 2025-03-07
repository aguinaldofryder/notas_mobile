import 'package:dio/dio.dart';
import 'package:notas/data/models/invoice_model.dart';
import 'package:notas/data/repositories/invoices/invoice_repository.dart';

class HttpInvoiceRepository implements InvoiceRepository{

  final Dio dio;

  HttpInvoiceRepository({
    required this.dio,
  });

  @override
  Future<List<InvoiceModel>> findAll() async {
    try {
      final response = await dio.get("https://notas.api.publitechsistemas.com.br/invoices");

      if(response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((e) => InvoiceModel.fromJson(e)).toList();
      } else {
        throw Exception("Erro ao buscar faturas");
      }
    } catch(e) {
      throw Exception("Erro ao buscar faturas");
    }  
  }
}