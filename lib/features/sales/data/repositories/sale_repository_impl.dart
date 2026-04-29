import 'package:hive/hive.dart';
import 'package:billing_app/features/sales/domain/entities/sale.dart';
import 'package:billing_app/features/sales/domain/repositories/sale_repository.dart';
import '../models/sale_model.dart';

class SaleRepositoryImpl implements SaleRepository {
  static const String salesBoxName = 'sales';

  @override
  Future<void> saveSale(Sale sale) async {
    final box = Hive.box<SaleModel>(salesBoxName);
    final saleModel = SaleModel.fromEntity(sale);
    await box.put(sale.id, saleModel);
  }

  @override
  Future<List<Sale>> getAllSales() async {
    final box = Hive.box<SaleModel>(salesBoxName);
    final sales = box.values.map((model) => model.toEntity()).toList();
    return sales;
  }
}
