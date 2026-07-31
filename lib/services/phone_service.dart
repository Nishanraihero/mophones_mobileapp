import 'package:hive/hive.dart';
import '../models/phone_listing.dart';

class PhoneService {
  static const _catalog = [
    PhoneListing(
      id: 'catalog_1',
      name: 'iPhone 15 Pro Max',
      price: 'Rs. 165,000',
      condition: 'Like New',
      description:
          '256GB, Natural Titanium. Battery health 98%. Includes box and charger.',
    ),
    PhoneListing(
      id: 'catalog_2',
      name: 'iPhone 14 Pro',
      price: 'Rs. 128,000',
      condition: 'Excellent',
      description:
          '128GB, Deep Purple. Fully functional with 6-month warranty.',
    ),
    PhoneListing(
      id: 'catalog_3',
      name: 'iPhone 13',
      price: 'Rs. 89,000',
      condition: 'Good',
      description:
          '128GB, Midnight. Minor scratches on frame, screen is flawless.',
    ),
    PhoneListing(
      id: 'catalog_4',
      name: 'iPhone 12',
      price: 'Rs. 69,000',
      condition: 'Very Good',
      description: '64GB, Blue. Great battery life, no Face ID issues.',
    ),
    PhoneListing(
      id: 'catalog_5',
      name: 'iPhone 11',
      price: 'Rs. 49,000',
      condition: 'Good',
      description: '64GB, White. Perfect for everyday use.',
    ),
  ];

  static Box get _adsBox => Hive.box('adsBox');

  static List<PhoneListing> getCatalog() => List.unmodifiable(_catalog);

  static List<PhoneListing> getUserAds() {
    return _adsBox.values
        .map((e) => PhoneListing.fromMap(Map<dynamic, dynamic>.from(e as Map)))
        .toList();
  }

  static List<PhoneListing> getAllListings() {
    return [...getCatalog(), ...getUserAds()];
  }

  static List<PhoneListing> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return getAllListings();
    return getAllListings().where((p) {
      return p.name.toLowerCase().contains(q) ||
          p.price.toLowerCase().contains(q) ||
          p.condition.toLowerCase().contains(q);
    }).toList();
  }

  static PhoneListing? findById(String id) {
    try {
      return getAllListings().firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static Future<void> addUserAd(PhoneListing listing) async {
    await _adsBox.add(listing.toMap());
  }

  static Future<void> deleteUserAdAt(int index) async {
    await _adsBox.deleteAt(index);
  }

  static int userAdCount() => _adsBox.length;
}
