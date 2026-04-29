import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../bloc/sales_bloc.dart';

class SalesPage extends StatelessWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales History'),
      ),
      body: BlocBuilder<SalesBloc, SalesState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.sales.isEmpty) {
            return const Center(child: Text('No sales yet'));
          }

          return ListView.builder(
            itemCount: state.sales.length,
            itemBuilder: (context, index) {
              final sale = state.sales[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ExpansionTile(
                  title: Text(
                    'Sale #${sale.id}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${DateFormat('dd/MM/yyyy HH:mm').format(sale.date)} - Total: \$${sale.totalAmount.toStringAsFixed(2)}',
                  ),
                  children: sale.items.map((item) {
                    return ListTile(
                      title: Text(item.product.name),
                      subtitle: Text(
                          'Qty: ${item.quantity} x \$${item.product.price.toStringAsFixed(2)}'),
                      trailing: Text(
                          '\$${(item.quantity * item.product.price).toStringAsFixed(2)}'),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
