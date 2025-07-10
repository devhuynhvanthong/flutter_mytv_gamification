import 'dart:convert';
import 'dart:developer';

import 'package:b2c_app_htv_phone_flutter/base/base_secure_store.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/authed/authed.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../repositorys/enum/enum_env.dart';
import '../repositorys/controller/app_controller.dart';
import '../utils/environment.dart';

@Singleton()
class AppStoreManager extends BaseSecureStorage {
  static const String _authed = "AUTHED";
  EnumEnvironment _env = EnumEnvironment.online;

  EnumEnvironment getEnv() {
    return _env;
  }

  void setEnv(EnumEnvironment value) {
    _env = value;
  }

  Future<void> setAuthedData(Authed? value) async {
    await write(_authed, jsonEncode(value?.toJson()));
  }

  Future<Authed?> getAuthedData() async {
    final result = await readValue(_authed);
    if (result != null) {
      return Authed.fromJson(jsonDecode(result) as Map<String, dynamic>);
    }
    return null;
  }

  void reset() {
    delete(_authed);
  }
}

