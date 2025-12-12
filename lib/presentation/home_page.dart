import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../logic/item_cubit.dart';
import 'add_item_page.dart';
import '../logic/item_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key}); // Added constructor key

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Items")),

      body: BlocBuilder<ItemCubit, ItemState>(
        builder: (context, state) {
          if (state.items.isEmpty) {
            return const Center(child: Text("No items yet"));
          }

          return ListView.builder(
            itemCount: state.items.length,
            itemBuilder: (context, index) {
              final item = state.items[index];

              return ListTile(
                title: Text(
                  item.title,
                  style: TextStyle(
                    decoration: item.isDone
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                leading: Checkbox(
                  value: item.isDone,
                  onChanged: (_) {
                    context.read<ItemCubit>().toggleItem(index);
                  },
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () =>
                      context.read<ItemCubit>().deleteItem(index),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddItemPage()),
        ),
      ),
    );
  }
}
