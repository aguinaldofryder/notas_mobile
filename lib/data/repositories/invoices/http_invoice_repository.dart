import 'package:dio/dio.dart';
import 'package:notas/data/auth_interceptor.dart';
import 'package:notas/data/models/create_invoice_model.dart';
import 'package:notas/data/models/invoice_model.dart';
import 'package:notas/data/repositories/invoices/invoice_repository.dart';
import 'package:notas/utils/result.dart';

class HttpInvoiceRepository extends InvoiceRepository {

  final Dio dio;

  HttpInvoiceRepository({
    required this.dio,
  }) { 
    dio.interceptors.add(AuthInterceptor());
  }

  @override
  Future<Result<List<InvoiceModel>>> findAll() async {
    try {
      final response = await dio.get("https://notas.api.publitechsistemas.com.br/invoices");

      if(response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final invoices = data.map((e) => InvoiceModel.fromJson(e)).toList();

        return Result.ok(invoices);
      } else {
        return Result.error(Exception("Erro ao buscar faturas"));
      }
    } catch(e) {
      return Result.error(Exception("Erro ao buscar faturas"));
    }  
  }

  @override
  Future<Result<String>> create(CreateInvoiceModel invoice) async {
    final response = await dio.post("https://notas.api.publitechsistemas.com.br/invoices", data: invoice.toJson());

    if(response.statusCode != 201) {
      return Result.error(Exception("Erro ao criar fatura"));
    }

    final id = response.data['id'];

    return Result.ok(id);
  }
}