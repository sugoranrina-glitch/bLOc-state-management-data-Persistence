import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/item_repository.dart';
import '../data/item_model.dart';
import 'item_state.dart';

class ItemCubit extends Cubit<ItemState> {
  final ItemRepository repository;

  ItemCubit(this.repository) : super(ItemState(items: [])) {
    loadItems();
  }

  void loadItems() {
    emit(ItemState(items: repository.getItems()));
  }

  void addItem(String title) {
    repository.addItem(ItemModel(title: title));
    loadItems();
  }

  void toggleItem(int index) {
    final item = state.items[index];
    final updated = ItemModel(
      title: item.title,
      isDone: !item.isDone,
    );

    repository.updateItem(index, updated);
    loadItems();
  }

  void deleteItem(int index) {
    repository.deleteItem(index);
    loadItems();
  }
}
