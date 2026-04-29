import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:billing_app/features/sales/domain/usecases/get_sales_usecase.dart';
import 'package:billing_app/features/sales/domain/entities/sale.dart';

part 'sales_event.dart';
part 'sales_state.dart';

class SalesBloc extends Bloc<SalesEvent, SalesState> {
  final GetSalesUseCase getSalesUseCase;

  SalesBloc({required this.getSalesUseCase}) : super(const SalesState()) {
    on<LoadSalesEvent>(_onLoadSales);
  }

  Future<void> _onLoadSales(
      LoadSalesEvent event, Emitter<SalesState> emit) async {
    emit(state.copyWith(isLoading: true));
    final result = await getSalesUseCase(null);
    result.fold(
      (failure) =>
          emit(state.copyWith(isLoading: false)), // Handle error if needed
      (sales) => emit(state.copyWith(sales: sales, isLoading: false)),
    );
  }
}
