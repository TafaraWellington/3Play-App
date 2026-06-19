import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/profile_card.dart';
import '../../../shared/models/profile_model.dart';
import '../../../core/theme/app_colors.dart';
import '../profile/profile_service.dart';

final discoverProfilesProvider = FutureProvider<List<ProfileModel>>((ref) async {
  return ref.read(profileServiceProvider).getDiscoverProfiles();
});

class DiscoverScreen extends ConsumerStatefulWidget {
  const DiscoverScreen({super.key});

  @override
  ConsumerState<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends ConsumerState<DiscoverScreen> {
  String _activeFilter = 'Distance';
  bool _showNotificationModal = false;

  @override
  void initState() {
    super.initState();
    // Simulate push notifications modal after 1.5 seconds
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _showNotificationModal = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profilesAsync = ref.watch(discoverProfilesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'Search',
          style: TextStyle(
            color: AppColors.foreground,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.foreground),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.tune, color: AppColors.foreground),
            onPressed: () {},
          ),
        ],
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                // Filter Tabs Bar
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  child: Row(
                    children: ['Distance', 'Last login', 'Newest'].map((filter) {
                      final isActive = _activeFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 12.0),
                        child: ChoiceChip(
                          label: Text(
                            filter,
                            style: TextStyle(
                              color: isActive ? Colors.white : AppColors.muted,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          selected: isActive,
                          selectedColor: AppColors.primary,
                          backgroundColor: AppColors.surfaceLight,
                          onSelected: (val) {
                            if (val) setState(() => _activeFilter = filter);
                          },
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Grid View of Profiles
                Expanded(
                  child: profilesAsync.when(
                    data: (profiles) {
                      if (profiles.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.people_outline, size: 64, color: AppColors.muted.withValues(alpha: 0.5)),
                              const SizedBox(height: 16),
                              const Text(
                                "No profiles found nearby.",
                                style: TextStyle(color: AppColors.muted, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        );
                      }

                      return GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.72,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: profiles.length,
                        itemBuilder: (context, index) {
                          return ProfileCard(profile: profiles[index]);
                        },
                      );
                    },
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (err, _) => Center(
                      child: Text('Error loading profiles', style: TextStyle(color: Colors.red.shade400)),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Push Notifications Dialog Modal
          if (_showNotificationModal)
            _buildNotificationModal(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.muted,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 1) context.push('/matches');
          if (index == 2) context.push('/profile');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.compass_calibration_outlined), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Matches'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  // Push Notifications Dialog
  Widget _buildNotificationModal() {
    return Positioned.fill(
      child: Container(
        color: Colors.black54,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_active_outlined,
                  color: AppColors.primary,
                  size: 32,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Enable push notifications?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.foreground,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Keep up to date on new connections and messages.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => setState(() => _showNotificationModal = false),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                ),
                child: const Text('Activate'),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => setState(() => _showNotificationModal = false),
                child: const Text(
                  'No thanks',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
