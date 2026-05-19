import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../shared/models/match_model.dart';
import '../../../shared/models/profile_model.dart';
import '../../../core/theme/app_colors.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MatchModel> mockMatches = [
      MatchModel(
        id: 'm1',
        profile1Id: 'me',
        profile2Id: 'p2',
        createdAt: DateTime.now(),
        otherProfile: ProfileModel(
          id: 'p2',
          userId: 'u2',
          displayName: 'Jessica',
          photos: ['https://images.unsplash.com/photo-1539571696357-5a69c17a67c6'],
        ),
      ),
      MatchModel(
        id: 'm2',
        profile1Id: 'me',
        profile2Id: 'p3',
        createdAt: DateTime.now(),
        otherProfile: ProfileModel(
          id: 'p3',
          userId: 'u3',
          displayName: 'Alex & Sam',
          photos: ['https://images.unsplash.com/photo-1517841905240-472988babdf9'],
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search matches...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: mockMatches.length,
              separatorBuilder: (context, index) => const Divider(color: Colors.white10),
              itemBuilder: (context, index) {
                final match = mockMatches[index];
                final profile = match.otherProfile!;
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(profile.photos![0]),
                    radius: 28,
                  ),
                  title: Text(
                    profile.displayName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text('Click to start chatting...'),
                  trailing: const Icon(Icons.chevron_right, color: Colors.white30),
                  onTap: () {
                    context.push('/chat', extra: profile);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
