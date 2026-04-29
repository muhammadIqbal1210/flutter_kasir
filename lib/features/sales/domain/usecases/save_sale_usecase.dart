import 'package:billing_app/core/error/failure.dart';
import 'package:billing_app/core/usecase/usecase.dart';
import 'package:billing_app/features/sales/domain/entities/sale.dart';
import 'package:billing_app/features/sales/domain/repositories/sale_repository.dart';
import 'package:fpdart/fpdart.dart';

class SaveSaleUseCase implements UseCase<void, Sale> {
  final SaleRepository repository;

  SaveSaleUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(Sale sale) async {
    try {
      await repository.saveSale(sale);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
