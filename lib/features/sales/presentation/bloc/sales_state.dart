part of 'sales_bloc.dart';

class SalesState extends Equatable {
  final List<Sale> sales;
  final bool isLoading;

  const SalesState({
    this.sales = const [],
    this.isLoading = false,
  });

  SalesState copyWith({
    List<Sale>? sales,
    bool? isLoading,
  }) {
    return SalesState(
      sales: sales ?? this.sales,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [sales, isLoading];
}
