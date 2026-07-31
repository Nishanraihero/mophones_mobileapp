import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/phone_listing.dart';
import '../services/phone_service.dart';
import '../theme/app_theme.dart';
import '../widgets/quick_action_card.dart';
import '../widgets/phone_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String email = '';
  final _searchController = TextEditingController();
  List<PhoneListing> _featured = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    final box = Hive.box('userBox');
    setState(() {
      email = box.get('email', defaultValue: 'Guest');
      _featured = PhoneService.getAllListings().take(3).toList();
    });
  }

  void _onSearch(String query) {
    setState(() {
      _featured = query.trim().isEmpty
          ? PhoneService.getAllListings().take(3).toList()
          : PhoneService.search(query);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSearching = _searchController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('Mophones'),
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.gradient),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome Back 👋',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    email,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _searchController,
                    onChanged: _onSearch,
                    decoration: InputDecoration(
                      hintText: 'Search iPhones...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: isSearching
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                _onSearch('');
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: AppColors.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  if (!isSearching) ...[
                    const SizedBox(height: 24),
                    Container(
                      height: 140,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: AppColors.gradient,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -20,
                            top: -20,
                            child: Icon(
                              Icons.phone_iphone_rounded,
                              size: 120,
                              color: Colors.white.withValues(alpha: 0.15),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.all(22),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Summer Sale 🔥',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Buy Certified iPhones\nwith Warranty',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: QuickActionCard(
                            title: 'Buy',
                            icon: Icons.shopping_cart_outlined,
                            color: const Color(0xFF3B82F6),
                            onTap: () => Navigator.pushNamed(context, '/buy'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: QuickActionCard(
                            title: 'Sell',
                            icon: Icons.sell_outlined,
                            color: AppColors.success,
                            onTap: () => Navigator.pushNamed(context, '/sell'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: QuickActionCard(
                            title: 'My Ads',
                            icon: Icons.list_alt_rounded,
                            color: AppColors.warning,
                            onTap: () => Navigator.pushNamed(context, '/myads'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: QuickActionCard(
                            title: 'Profile',
                            icon: Icons.person_outline,
                            color: const Color(0xFF8B5CF6),
                            onTap: () => Navigator.pushNamed(context, '/profile'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                  ],
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isSearching ? 'Search Results' : 'Featured Phones',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      if (!isSearching)
                        TextButton(
                          onPressed: () => Navigator.pushNamed(context, '/buy'),
                          child: const Text('See All'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_featured.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Text(
                          'No phones found',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ),
                    )
                  else
                    ..._featured.map((p) => PhoneCard(listing: p)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
