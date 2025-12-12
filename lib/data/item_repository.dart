import 'package:hive/hive.dart';
import '../data/item_model.dart';

class ItemRepository {
  final String boxName = "itemsBox";

  Future<void> init() async {
    await Hive.openBox<ItemModel>(boxName);
  }

  Box<ItemModel> get box => Hive.box<ItemModel>(boxName);

  List<ItemModel> getItems() => box.values.toList();

  void addItem(ItemModel item) => box.add(item);

  void deleteItem(int index) => box.deleteAt(index);

  void updateItem(int index, ItemModel item) => box.putAt(index, item);
}
