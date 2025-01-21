import 'package:notas/utils/nil.dart';
import 'package:notas/utils/result.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  Future<Result<Nil>> setString(String key, String value) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      await sharedPreferences.setString(key, value);
      return Result.ok(nil);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<String?>> getString(String key) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      final value = sharedPreferences.getString(key);
      return Result.ok(value);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<Nil>> remove(String key) async {
    try {
      final sharedPreferences = await SharedPreferences.getInstance();
      await sharedPreferences.remove(key);
      return Result.ok(nil);
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}
