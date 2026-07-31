import 'dart:io';
import 'package:flutter/material.dart';
import '../models/phone_listing.dart';
import '../services/order_service.dart';
import '../services/wishlist_service.dart';
import '../theme/app_theme.dart';

class BuyProductScreen extends StatefulWidget {
  final PhoneListing listing;

  const BuyProductScreen({super.key, required this.listing});

  @override
  State<BuyProductScreen> createState() => _BuyProductScreenState();
}

class _BuyProductScreenState extends State<BuyProductScreen> {
  late bool _isWishlisted;

  @override
  void initState() {
    super.initState();
    _isWishlisted = WishlistService.contains(widget.listing.id);
  }

  Future<void> _toggleWishlist() async {
    await WishlistService.toggle(widget.listing);
    setState(() => _isWishlisted = WishlistService.contains(widget.listing.id));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isWishlisted
              ? 'Added to wishlist ❤️'
              : 'Removed from wishlist',
        ),
      ),
    );
  }

  Future<void> _buyNow() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Purchase'),
        content: Text(
          'Buy ${widget.listing.name} for ${widget.listing.price}?',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Buy Now')),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await OrderService.placeOrder(widget.listing);
    if (!mounted) return;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Purchase Successful! 🎉'),
        content: Text(
          'You have successfully purchased ${widget.listing.name}. '
          'The seller will contact you shortly.',
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _contactSeller() {
    final seller = widget.listing.sellerEmail ?? 'support@mophones.com';
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Contact Seller'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Seller: $seller'),
            const SizedBox(height: 8),
            const Text('Phone: +977 9800000000'),
            const SizedBox(height: 8),
            const Text('Available 9 AM – 6 PM'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }

  Widget _specTile(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: AppColors.textPrimary)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final listing = widget.listing;
    final hasImage = listing.imagePath != null &&
        listing.imagePath!.isNotEmpty &&
        File(listing.imagePath!).existsSync();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          IconButton(
            icon: Icon(
              _isWishlisted ? Icons.favorite : Icons.favorite_border,
              color: _isWishlisted ? AppColors.error : Colors.white,
            ),
            onPressed: _toggleWishlist,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
                image: hasImage
                    ? DecorationImage(
                        image: FileImage(File(listing.imagePath!)),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: hasImage
                  ? null
                  : const Icon(Icons.phone_iphone_rounded, size: 120, color: AppColors.primary),
            ),
            const SizedBox(height: 24),
            Text(
              listing.name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
            Text(
              listing.price,
              style: const TextStyle(fontSize: 24, color: AppColors.primary, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(listing.condition, style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w600)),
                ),
                if (listing.isUserListing) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('User Listing', style: TextStyle(color: AppColors.warning, fontWeight: FontWeight.w600)),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: AppTheme.cardShadow(),
              child: Column(
                children: [
                  _specTile(Icons.verified_outlined, 'Condition', listing.condition),
                  if (listing.sellerEmail != null)
                    _specTile(Icons.person_outline, 'Seller', listing.sellerEmail!),
                  _specTile(Icons.security_rounded, 'Warranty', listing.isUserListing ? 'No warranty' : '6 Months'),
                  _specTile(Icons.local_shipping_outlined, 'Delivery', '2-3 business days'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Description', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            const SizedBox(height: 10),
            Text(
              listing.description.isNotEmpty
                  ? listing.description
                  : 'Certified pre-owned iPhone in great condition.',
              style: const TextStyle(fontSize: 15, color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _toggleWishlist,
                    icon: Icon(_isWishlisted ? Icons.favorite : Icons.favorite_border),
                    label: Text(_isWishlisted ? 'Wishlisted' : 'Wishlist'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _buyNow,
                    icon: const Icon(Icons.shopping_cart_outlined),
                    label: const Text('Buy Now'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: Colors.white,
                ),
                onPressed: _contactSeller,
                icon: const Icon(Icons.phone_outlined),
                label: const Text('Contact Seller'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
