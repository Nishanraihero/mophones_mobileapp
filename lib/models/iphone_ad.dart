import 'package:hive/hive.dart';

part 'iphone_ad.g.dart';

@HiveType(typeId: 0)
class IphoneAd {
  @HiveField(0)
  String model;

  @HiveField(1)
  String price;

  @HiveField(2)
  String description;

  @HiveField(3)
  String? imagePath;

  IphoneAd(
      {required this.model,
      required this.price,
      required this.description,
      String? imagePath});
}
