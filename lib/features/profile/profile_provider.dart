import 'package:flutter/material.dart';
import 'package:new_app/shared/storage/local_storage.dart';

class ProfileProvider extends ChangeNotifier {
  String name = '';

  Future<void> loadName() async {
    name = await LocalStorage.getName() ?? '';
    notifyListeners();
  }

  Future<void> saveName(String value) async {
    name = value;
    await LocalStorage.saveName(value);
    notifyListeners();
  }
}
