import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'widgets/profile_card.dart';
import '../../../shared/models/profile_model.dart';
import '../../../core/theme/app_colors.dart';
import '../profile/profile_service.dart';

final discoverProfilesProvider = FutureProvider<List<ProfileModel>>((ref) async {
  final profileService = ref.read(profileServiceProvider);
  return profileService.getDiscoverProfiles();
});

class DiscoverScreen extends ConsumerStatefulWidget {
  const DiscoverScreen({super.key});

  @override
  ConsumerState<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends ConsumerState<DiscoverScreen> {
  final CardSwiperController controller = CardSwiperController();

  @override
  Widget build(BuildContext context) {
    final profilesAsyncValue = ref.watch(discoverProfilesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover'),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
          child: Column(
            children: [
              Expanded(
                child: profilesAsyncValue.when(
                  data: (profiles) {
                    if (profiles.isEmpty) {
                      return const Center(
                        child: Text('No more profiles to show right now.', style: TextStyle(color: Colors.white70)),
                      );
                    }
                    return CardSwiper(
                      controller: controller,
                      cardsCount: profiles.length,
                      onSwipe: _onSwipe,
                      onUndo: _onUndo,
                      numberOfCardsDisplayed: profiles.length > 2 ? 3 : profiles.length,
                      backCardOffset: const Offset(40, 40),
                      padding: const EdgeInsets.all(0),
                      cardBuilder: (context, index, horizontalThresholdPercentage, verticalThresholdPercentage) {
                        return ProfileCard(profile: profiles[index]);
                      },
                    );
                  },
                  loading: () => const Center(child: CircularProgressIndicator()),
                  error: (err, stack) => Center(child: Text('Error: $err', style: const TextStyle(color: Colors.red))),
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
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.white30,
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) {
            context.push('/matches');
          } else if (index == 2) {
            context.push('/profile');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Discover'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Matches'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  bool _onSwipe(int previousIndex, int? currentIndex, CardSwiperDirection direction) {
    debugPrint('The card $previousIndex was swiped to the ${direction.name}');
    return true;
  }

  bool _onUndo(int? previousIndex, int currentIndex, CardSwiperDirection direction) {
    debugPrint('The card $currentIndex was undone from the ${direction.name}');
    return true;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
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
          border: Border.all(color: color.withOpacity(0.5), width: 2),
          color: color.withOpacity(0.1),
        ),
        child: Icon(icon, color: color, size: 32),
      ),
    );
  }
}
