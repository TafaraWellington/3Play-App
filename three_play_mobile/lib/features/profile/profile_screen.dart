import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/supabase_client.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/profile_model.dart';
import 'profile_service.dart';
import '../subscription/subscription_screen.dart';

final myProfileProvider = FutureProvider<ProfileModel?>((ref) async {
  return ref.read(profileServiceProvider).getMyProfile();
});

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(myProfileProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: profileAsync.when(
        data: (profile) => _buildContent(context, ref, profile),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Could not load profile.')),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.muted,
        currentIndex: 2,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == 0) context.go('/discover');
          if (index == 1) context.push('/matches');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.compass_calibration_outlined), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Matches'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildContent(
      BuildContext context, WidgetRef ref, ProfileModel? profile) {
    final hasPhoto = profile?.photos?.isNotEmpty ?? false;
    final photoUrl = hasPhoto ? profile!.photos![0] : null;
    final displayName = profile?.displayName ?? "User";
    final age = profile?.age ?? 40;
    final roleSymbol = profile?.role == 'COUPLE' ? 'C' : 'M';
    final location = profile?.location ?? "Midrand";

    return SingleChildScrollView(
      child: Column(
        children: [
          // 1. Gradient Header Background
          Stack(
            children: [
              Container(
                height: 180,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFCE7F3), Color(0xFFFDF2F8), Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
                ),
              ),

              // Title and Subscribe button
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Me',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SubscriptionScreen(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.workspace_premium, color: Colors.white, size: 18),
                        label: const Text('Subscribe'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          minimumSize: Size.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          elevation: 4,
                        ).copyWith(
                          backgroundColor: WidgetStateProperty.all(AppColors.primary),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // 2. Profile Details (Avatar and text overlapping header)
          Transform.translate(
            offset: const Offset(0, -40),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                      ],
                      image: photoUrl != null
                          ? DecorationImage(image: NetworkImage(photoUrl), fit: BoxFit.cover)
                          : null,
                      color: AppColors.surfaceLight,
                    ),
                    child: photoUrl == null
                        ? const Icon(Icons.person, size: 48, color: Colors.black26)
                        : null,
                  ),
                  const SizedBox(width: 16),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.foreground,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$age | $roleSymbol | $location',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.muted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Action Buttons (Edit Profile and Settings side-by-side)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => context.push('/profile/edit'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text('Edit profile'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.settings_outlined, color: AppColors.muted),
                    label: const Text('Settings'),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey.shade300),
                      foregroundColor: AppColors.foreground,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // 4. Options Menu List as White rounded cards
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
            child: Column(
              children: [
                _buildOptionCard(
                  icon: Icons.verified_user_outlined,
                  title: 'Verify Account',
                  onTap: () => context.push('/profile/verify'),
                ),
                _buildOptionCard(
                  icon: Icons.remove_red_eye_outlined,
                  title: 'Who Viewed Me',
                  onTap: () {},
                ),
                _buildOptionCard(
                  icon: Icons.favorite_border_outlined,
                  title: 'Who Likes Me',
                  onTap: () {},
                ),
                _buildOptionCard(
                  icon: Icons.book_online_outlined,
                  title: 'My Likes',
                  onTap: () {},
                ),

                const SizedBox(height: 24),
                // Log Out Button
                TextButton(
                  onPressed: () async {
                    await supabase.auth.signOut();
                    if (context.mounted) context.go('/');
                  },
                  child: const Text(
                    'Log Out',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.white,
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: AppColors.foreground),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.foreground,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
      ),
    );
  }
}
