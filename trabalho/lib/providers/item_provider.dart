import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/item_model.dart';

class ItemProvider with ChangeNotifier {
  List<Item> _items = [];

  List<Item> get items => _items;

  void addItem(String name, String description) {
    var newItem = Item(id: Uuid().v4(), name: name, description: description);
    _items.add(newItem);
    notifyListeners();
  }

  void updateItem(String id, String name, String description) {
    var itemIndex = _items.indexWhere((item) => item.id == id);
    if (itemIndex >= 0) {
      _items[itemIndex] = Item(id: id, name: name, description: description);
      notifyListeners();
    }
  }

  void deleteItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
}
