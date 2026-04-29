import '../entities/sale.dart';

abstract class SaleRepository {
  Future<void> saveSale(Sale sale);
  Future<List<Sale>> getAllSales();
}
