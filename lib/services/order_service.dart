import 'package:hive/hive.dart';
import '../models/phone_listing.dart';

class OrderService {
  static Box get _box => Hive.box('ordersBox');

  static List<Map<String, dynamic>> getAll() {
    return _box.values
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList()
        .reversed
        .toList();
  }

  static int count() => _box.length;

  static Future<void> placeOrder(PhoneListing phone) async {
    await _box.add({
      'phoneId': phone.id,
      'name': phone.name,
      'price': phone.price,
      'condition': phone.condition,
      'purchasedAt': DateTime.now().toIso8601String(),
    });
  }
}
