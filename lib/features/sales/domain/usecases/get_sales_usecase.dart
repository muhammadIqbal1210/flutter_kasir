import 'package:billing_app/core/error/failure.dart';
import 'package:billing_app/core/usecase/usecase.dart';
import 'package:billing_app/features/sales/domain/entities/sale.dart';
import 'package:billing_app/features/sales/domain/repositories/sale_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetSalesUseCase implements UseCase<List<Sale>, void> {
  final SaleRepository repository;

  GetSalesUseCase(this.repository);

  @override
  Future<Either<Failure, List<Sale>>> call(void params) async {
    try {
      final sales = await repository.getAllSales();
      return Right(sales);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
