import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/phone_listing.dart';
import '../services/phone_service.dart';
import '../theme/app_theme.dart';
import 'buy_product_screen.dart';

class MyAdsScreen extends StatefulWidget {
  const MyAdsScreen({super.key});

  @override
  State<MyAdsScreen> createState() => _MyAdsScreenState();
}

class _MyAdsScreenState extends State<MyAdsScreen> {
  late Box adsBox;

  @override
  void initState() {
    super.initState();
    adsBox = Hive.box('adsBox');
  }

  void _refresh() => setState(() {});

  void deleteAd(int index) async {
    final ad = PhoneListing.fromMap(
      Map<dynamic, dynamic>.from(adsBox.getAt(index) as Map),
    );

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Ad'),
        content: Text('Remove ${ad.name} from your listings?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await PhoneService.deleteUserAdAt(index);
    _refresh();

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Advertisement deleted')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('My Advertisements')),
      body: adsBox.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.inventory_2_outlined, size: 64, color: AppColors.primary),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'No advertisements yet',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 8),
                  const Text('List your first iPhone to get started', style: TextStyle(color: AppColors.textSecondary)),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await Navigator.pushNamed(context, '/sell');
                      _refresh();
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Sell iPhone'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: adsBox.length,
              itemBuilder: (context, index) {
                final ad = PhoneListing.fromMap(
                  Map<dynamic, dynamic>.from(adsBox.getAt(index) as Map),
                );
                final hasImage = ad.imagePath != null &&
                    ad.imagePath!.isNotEmpty &&
                    File(ad.imagePath!).existsSync();

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: AppTheme.cardShadow(),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BuyProductScreen(listing: ad),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    gradient: hasImage ? null : AppColors.gradient,
                                    borderRadius: BorderRadius.circular(12),
                                    image: hasImage
                                        ? DecorationImage(
                                            image: FileImage(File(ad.imagePath!)),
                                            fit: BoxFit.cover,
                                          )
                                        : null,
                                  ),
                                  child: hasImage
                                      ? null
                                      : const Icon(Icons.phone_iphone_rounded, color: Colors.white),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(ad.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17, color: AppColors.textPrimary)),
                                      const SizedBox(height: 4),
                                      Text(ad.price, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: AppColors.success.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(ad.condition, style: const TextStyle(color: AppColors.success, fontSize: 12, fontWeight: FontWeight.w600)),
                                ),
                              ],
                            ),
                            if (ad.description.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Text(
                                ad.description,
                                style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                            const SizedBox(height: 14),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppColors.error,
                                  side: const BorderSide(color: AppColors.error),
                                ),
                                onPressed: () => deleteAd(index),
                                icon: const Icon(Icons.delete_outline, size: 20),
                                label: const Text('Delete'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: adsBox.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: () async {
                await Navigator.pushNamed(context, '/sell');
                _refresh();
              },
              icon: const Icon(Icons.add),
              label: const Text('New Ad'),
            )
          : null,
    );
  }
}
