import 'package:flutter/material.dart';
import '../models/phone_listing.dart';
import '../services/order_service.dart';
import '../services/phone_service.dart';
import '../services/wishlist_service.dart';
import '../theme/app_theme.dart';
import '../widgets/phone_card.dart';

class BuyScreen extends StatefulWidget {
  const BuyScreen({super.key});

  @override
  State<BuyScreen> createState() => _BuyScreenState();
}

class _BuyScreenState extends State<BuyScreen> {
  final _searchController = TextEditingController();
  List<PhoneListing> _phones = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    setState(() => _phones = PhoneService.getAllListings());
  }

  void _onSearch(String query) {
    setState(() {
      _phones = PhoneService.search(query);
    });
  }

  Future<void> _toggleWishlist(PhoneListing phone) async {
    await WishlistService.toggle(phone);
    setState(() {});
    if (!mounted) return;
    final added = WishlistService.contains(phone.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          added
              ? '${phone.name} added to wishlist ❤️'
              : '${phone.name} removed from wishlist',
        ),
      ),
    );
  }

  Future<void> _confirmBuy(PhoneListing phone) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Purchase'),
        content: Text(
          'Buy ${phone.name} for ${phone.price}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await OrderService.placeOrder(phone);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Successfully purchased ${phone.name}! 🎉'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Buy iPhones')),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            color: AppColors.surface,
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: 'Search iPhones...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearch('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: AppColors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: _phones.isEmpty
                ? const Center(
                    child: Text(
                      'No phones found',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _phones.length,
                    itemBuilder: (context, index) {
                      final phone = _phones[index];
                      return PhoneListTile(
                        listing: phone,
                        isWishlisted: WishlistService.contains(phone.id),
                        onWishlistToggle: () => _toggleWishlist(phone),
                        onBuy: () => _confirmBuy(phone),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
