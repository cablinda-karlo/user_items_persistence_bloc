import 'package:hydrated_bloc/hydrated_bloc.dart';
import '../models/item.dart';

class ItemsCubit extends HydratedCubit<List<Item>> {
  ItemsCubit() : super([]);

  void addItem(String title) {
    emit([...state, Item(title: title)]);
  }

  void updateItem(String id, String newTitle) {
    emit(state.map((item) {
      if (item.id == id) return item.copyWith(title: newTitle);
      return item;
    }).toList());
  }

  void toggleComplete(String id) {
    emit(state.map((item) {
      if (item.id == id) {
        return item.copyWith(completed: !item.completed);
      }
      return item;
    }).toList());
  }

  void deleteItem(String id) {
    emit(state.where((item) => item.id != id).toList());
  }

  @override
  List<Item>? fromJson(Map<String, dynamic> json) {
    final items = json['items'] as List<dynamic>?;
    if (items == null) return [];
    return items.map((e) => Item.fromMap(Map<String, dynamic>.from(e))).toList();
  }

  @override
  Map<String, dynamic>? toJson(List<Item> state) {
    return {'items': state.map((e) => e.toMap()).toList()};
  }
}
