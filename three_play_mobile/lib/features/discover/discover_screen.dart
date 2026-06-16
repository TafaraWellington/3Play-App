import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'widgets/profile_card.dart';
import '../../../shared/models/profile_model.dart';
import '../../../core/theme/app_colors.dart';
import '../profile/profile_service.dart';
import 'swipe_service.dart';

final discoverProfilesProvider = FutureProvider<List<ProfileModel>>((ref) async {
  return ref.read(profileServiceProvider).getDiscoverProfiles();
});

class DiscoverScreen extends ConsumerStatefulWidget {
  const DiscoverScreen({super.key});

  @override
  ConsumerState<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends ConsumerState<DiscoverScreen> {
  final CardSwiperController controller = CardSwiperController();
  List<ProfileModel> _profiles = [];
  String? _myProfileId;
  bool _showMatchBanner = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final myProfile = await ref.read(profileServiceProvider).getMyProfile();
    if (mounted) setState(() => _myProfileId = myProfile?.id);
  }

  @override
  Widget build(BuildContext context) {
    final profilesAsync = ref.watch(discoverProfilesProvider);

    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: '3',
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              TextSpan(
                text: 'play',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
              child: Column(
                children: [
                  Expanded(
                    child: profilesAsync.when(
                      data: (profiles) {
                        _profiles = profiles;
                        if (profiles.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.people_outline,
                                    size: 64, color: Colors.white24),
                                const SizedBox(height: 16),
                                const Text(
                                  "You've seen everyone for now.\nCheck back later!",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: Colors.white54),
                                ),
                              ],
                            ),
                          );
                        }
                        return CardSwiper(
                          controller: controller,
                          cardsCount: profiles.length,
                          onSwipe: _onSwipe,
                          numberOfCardsDisplayed:
                              profiles.length > 2 ? 3 : profiles.length,
                          backCardOffset: const Offset(40, 40),
                          padding: EdgeInsets.zero,
                          cardBuilder: (context, index, hThresh, vThresh) {
                            return ProfileCard(profile: profiles[index]);
                          },
                        );
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (err, _) => Center(
                        child: Text('Error loading profiles',
                            style: TextStyle(color: Colors.red.shade300)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _ActionButton(
                        icon: Icons.close,
                        color: Colors.red,
                        onTap: () => controller.swipe(CardSwiperDirection.left),
                      ),
                      _ActionButton(
                        icon: Icons.undo,
                        color: Colors.grey,
                        onTap: () => controller.undo(),
                      ),
                      _ActionButton(
                        icon: Icons.favorite,
                        color: AppColors.primary,
                        onTap: () => controller.swipe(CardSwiperDirection.right),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Match banner
            if (_showMatchBanner)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: _MatchBanner(onDismiss: () {
                  setState(() => _showMatchBanner = false);
                }),
              ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.white30,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) context.push('/matches');
          if (index == 2) context.push('/profile');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Discover'),
          BottomNavigationBarItem(
              icon: Icon(Icons.favorite), label: 'Matches'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  bool _onSwipe(
      int previousIndex, int? currentIndex, CardSwiperDirection direction) {
    if (_myProfileId == null || _profiles.isEmpty) return true;
    final liked = direction == CardSwiperDirection.right;
    final target = _profiles[previousIndex];
    ref.read(swipeServiceProvider).swipe(
      myProfileId: _myProfileId!,
      targetProfileId: target.id,
      liked: liked,
    ).then((matchId) {
      if (matchId != null && mounted) {
        setState(() => _showMatchBanner = true);
      }
    });
    return true;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

class _MatchBanner extends StatelessWidget {
  final VoidCallback onDismiss;
  const _MatchBanner({required this.onDismiss});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 20,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.favorite, color: Colors.white),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "It's a Match! 🎉",
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
          ),
          GestureDetector(
            onTap: onDismiss,
            child: const Icon(Icons.close, color: Colors.white70, size: 18),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color.withValues(alpha: 0.5), width: 2),
          color: color.withValues(alpha: 0.1),
        ),
        child: Icon(icon, color: color, size: 32),
      ),
    );
  }
}
