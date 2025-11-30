import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/items_cubit.dart';
import '../models/item.dart';
import '../widgets/add_item_dialog.dart';

class ItemsPage extends StatelessWidget {
  const ItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ItemsCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Items'),
        elevation: 4,
      ),
      body: BlocBuilder<ItemsCubit, List<Item>>(
        builder: (context, items) {
          if (items.isEmpty) {
            return const Center(
              child: Text(
                "No items yet. Tap + to add.",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return Dismissible(
                key: Key(item.id),
                direction: DismissDirection.endToStart,
                onDismissed: (_) => cubit.deleteItem(item.id),
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  color: Colors.redAccent,
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    leading: Checkbox(
                      value: item.completed,
                      onChanged: (_) => cubit.toggleComplete(item.id),
                      activeColor: Colors.teal,
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        decoration: item.completed
                            ? TextDecoration.lineThrough
                            : null,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      "Created: ${item.createdAt.toLocal()}",
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    onTap: () async {
                      final updatedTitle = await showDialog<String?>(
                        context: context,
                        builder: (_) => AddItemDialog(
                          initialText: item.title,
                          title: "Edit Item",
                        ),
                      );

                      if (updatedTitle != null &&
                          updatedTitle.trim().isNotEmpty) {
                        cubit.updateItem(item.id, updatedTitle.trim());
                      }
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final text = await showDialog<String?>(
            context: context,
            builder: (_) => const AddItemDialog(),
          );

          if (text != null && text.trim().isNotEmpty) {
            cubit.addItem(text.trim());
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
