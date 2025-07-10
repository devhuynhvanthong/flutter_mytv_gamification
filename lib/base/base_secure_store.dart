import 'package:flutter/cupertino.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class BaseSecureStorage {
  @protected
  final instantSecureStorage = FlutterSecureStorage();
  final androidOptions = AndroidOptions(encryptedSharedPreferences: true);
  final iosOptions =
      IOSOptions(accessibility: KeychainAccessibility.first_unlock);

  Future<dynamic> readValue(String key) async {
    return await instantSecureStorage.read(
        key: key, aOptions: androidOptions, iOptions: iosOptions);
  }

  Future<Map<String, dynamic>> readAllValue() async {
    return await instantSecureStorage.readAll();
  }

  void delete(String key) {
    instantSecureStorage.delete(
        key: key, aOptions: androidOptions, iOptions: iosOptions);
  }

  void clean() {
    instantSecureStorage.deleteAll(
        aOptions: androidOptions, iOptions: iosOptions);
  }

  Future<void> write(String key, dynamic value) async {
    await instantSecureStorage.write(
        key: key, value: value, aOptions: androidOptions, iOptions: iosOptions);
  }
}
