import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:order_management/models/order.dart';
import 'package:order_management/provider/order_provider.dart';
import 'package:provider/provider.dart';
import '../screens/order_form_screen.dart';


class OrderTile extends StatelessWidget {
  final Order order;
  const OrderTile({super.key, required this.order});


  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<OrderProvider>(context, listen: false);
    return Slidable(
      key: ValueKey(order.id),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (ctx) async {
// edit
              await Navigator.of(context).push(MaterialPageRoute(builder: (_) => OrderFormScreen(order: order)));
              prov.loadOrders();
            },
            backgroundColor: Colors.blue,
            icon: Icons.edit,
            label: 'Edit',
          ),
          SlidableAction(
            onPressed: (ctx) async {
// delete
              final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(title: const Text('Delete'), content: const Text('Delete this order?'), actions: [TextButton(onPressed: null, child: Text('Cancel')),],),);
              if (ok == true) {
                await prov.deleteOrder(order.id);
              }
            },
            backgroundColor: Colors.red,
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      child: ListTile(
        title: Text(order.customerName),
        subtitle: Text('${order.product} • qty: \${order.quantity}'),
        trailing: PopupMenuButton<String>(
          onSelected: (v) async {
            final updated = Order(
              id: order.id,
              customerName: order.customerName,
              product: order.product,
              quantity: order.quantity,
              status: v,
              createdAt: order.createdAt,
            );
            await prov.updateOrder(updated);
          },
          itemBuilder: (_) => ['pending', 'processing', 'completed'].map((s) => PopupMenuItem(value: s, child: Text(s))).toList(),
          child: Chip(label: Text(order.status)),
        ),
      ),
    );
  }
}