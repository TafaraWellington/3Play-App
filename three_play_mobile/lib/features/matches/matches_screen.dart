import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../shared/models/match_model.dart';
import '../../../core/theme/app_colors.dart';
import 'match_service.dart';

final matchesProvider = FutureProvider<List<MatchModel>>((ref) async {
  return ref.read(matchServiceProvider).getMyMatches();
});

class MatchesScreen extends ConsumerWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matchesAsync = ref.watch(matchesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Matches')),
      body: matchesAsync.when(
        data: (matches) {
          if (matches.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.white24),
                  const SizedBox(height: 16),
                  const Text(
                    'No matches yet.\nKeep swiping!',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 16),
                  ),
                ],
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: matches.length,
            separatorBuilder: (_, __) =>
                const Divider(color: Colors.white10, height: 1),
            itemBuilder: (context, index) {
              final match = matches[index];
              final profile = match.otherProfile;
              if (profile == null) return const SizedBox.shrink();

              return ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.surface,
                  backgroundImage: (profile.photos != null &&
                          profile.photos!.isNotEmpty)
                      ? NetworkImage(profile.photos![0])
                      : null,
                  child: (profile.photos == null || profile.photos!.isEmpty)
                      ? const Icon(Icons.person, color: Colors.white54)
                      : null,
                ),
                title: Text(
                  profile.displayName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  profile.location ?? 'Tap to start chatting',
                  style: const TextStyle(color: Colors.white54, fontSize: 13),
                ),
                trailing: const Icon(Icons.chevron_right, color: Colors.white30),
                onTap: () => context.push('/chat', extra: {
                  'matchId': match.id,
                  'profile': profile,
                }),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Text('Error loading matches',
              style: TextStyle(color: Colors.red.shade300)),
        ),
      ),
    );
  }
}
