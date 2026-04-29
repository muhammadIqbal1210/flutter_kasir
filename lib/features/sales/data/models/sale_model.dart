import 'package:hive/hive.dart';
import 'package:billing_app/features/sales/domain/entities/sale.dart';
import 'cart_item_model.dart';

part 'sale_model.g.dart';

@HiveType(typeId: 4)
class SaleModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final DateTime date;

  @HiveField(2)
  final List<CartItemModel> items;

  @HiveField(3)
  final double totalAmount;

  SaleModel({
    required this.id,
    required this.date,
    required this.items,
    required this.totalAmount,
  });

  factory SaleModel.fromEntity(Sale sale) {
    return SaleModel(
      id: sale.id,
      date: sale.date,
      items: sale.items.map((item) => CartItemModel.fromEntity(item)).toList(),
      totalAmount: sale.totalAmount,
    );
  }

  Sale toEntity() {
    return Sale(
      id: id,
      date: date,
      items: items.map((item) => item.toEntity()).toList(),
      totalAmount: totalAmount,
    );
  }
}
