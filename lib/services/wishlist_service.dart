import 'package:hive/hive.dart';
import '../models/phone_listing.dart';
import 'phone_service.dart';

class WishlistService {
  static Box get _box => Hive.box('wishlistBox');

  static List<PhoneListing> getAll() {
    final ids = _box.values.cast<String>().toList();
    return ids
        .map(PhoneService.findById)
        .whereType<PhoneListing>()
        .toList();
  }

  static bool contains(String id) => _box.values.contains(id);

  static Future<void> toggle(PhoneListing phone) async {
    if (contains(phone.id)) {
      await remove(phone.id);
    } else {
      await add(phone.id);
    }
  }

  static Future<void> add(String id) async {
    if (!contains(id)) {
      await _box.add(id);
    }
  }

  static Future<void> remove(String id) async {
    final keysToRemove = <dynamic>[];
    for (final key in _box.keys) {
      if (_box.get(key) == id) keysToRemove.add(key);
    }
    for (final key in keysToRemove) {
      await _box.delete(key);
    }
  }

  static int count() => _box.length;
}
