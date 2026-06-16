import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/supabase_client.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/profile_model.dart';
import 'profile_service.dart';

final myProfileProvider = FutureProvider<ProfileModel?>((ref) async {
  return ref.read(profileServiceProvider).getMyProfile();
});

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(myProfileProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: profileAsync.when(
        data: (profile) => _buildContent(context, ref, profile),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) => const Center(child: Text('Could not load profile.')),
      ),
    );
  }

  Widget _buildContent(
      BuildContext context, WidgetRef ref, ProfileModel? profile) {
    final email = supabase.auth.currentUser?.email ?? '';
    final hasPhoto = profile?.photos?.isNotEmpty ?? false;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 16),
          // Avatar
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 56,
                backgroundColor: AppColors.surface,
                backgroundImage:
                    hasPhoto ? NetworkImage(profile!.photos![0]) : null,
                child: !hasPhoto
                    ? const Icon(Icons.person, size: 56, color: Colors.white54)
                    : null,
              ),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
                child: const Icon(Icons.edit, size: 16, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Name
          Text(
            profile?.displayName ?? 'Complete your profile',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            email,
            style: const TextStyle(color: Colors.white54, fontSize: 14),
          ),
          const SizedBox(height: 24),
          // Info cards
          _InfoRow(Icons.location_on_outlined, profile?.location ?? '—'),
          _InfoRow(Icons.people_outline,
              profile?.role == 'COUPLE' ? 'Couple' : 'Single'),
          if (profile?.lookingFor != null)
            _InfoRow(Icons.favorite_outline, profile!.lookingFor!),
          if (profile?.bio != null && profile!.bio!.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('About me',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.white70)),
                  const SizedBox(height: 8),
                  Text(profile.bio!,
                      style: const TextStyle(color: Colors.white)),
                ],
              ),
            ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            icon: const Icon(Icons.edit),
            label: const Text('Edit Profile'),
            onPressed: () {},
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () async {
              await supabase.auth.signOut();
              if (context.mounted) context.go('/');
            },
            child: const Text('Log Out',
                style: TextStyle(color: Colors.red, fontSize: 15)),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 15)),
        ],
      ),
    );
  }
}
