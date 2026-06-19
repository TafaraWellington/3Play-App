import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../profile/profile_service.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLoading = false;
  bool _showLocationModal = false;

  // Step 1: Account Info
  final _nicknameController = TextEditingController(text: "Wellies");
  final _emailController = TextEditingController(text: "wellington.chireshe@gmail.com");
  final _passwordController = TextEditingController(text: "password123");

  // Step 2: Gender & Age
  String _gender = 'Man';
  double _age = 40;

  // Step 3: Location
  String _country = 'South Africa';
  String _state = 'Gauteng';
  String _city = 'Midrand';

  // Step 4: Avatar (Mock url for avatar upload)
  final String _avatarUrl = "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?q=80&w=1887&auto=format&fit=crop";

  @override
  void initState() {
    super.initState();
    // Show location modal shortly after transitioning to step 3
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nicknameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _nextPage() async {
    if (_currentPage < 3) {
      if (_currentPage == 1) {
        // Trigger location modal display when moving to location step
        setState(() => _showLocationModal = true);
      }
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      // Complete Sign Up
      setState(() => _isLoading = true);
      final profileService = ref.read(profileServiceProvider);
      
      final profile = await profileService.updateProfile(
        displayName: _nicknameController.text,
        role: _gender == 'Couple' ? 'COUPLE' : 'SINGLE',
        age: _age.toInt(),
        location: "$_city, $_state",
        bio: "Hey there! I am using 3play.",
        photos: [_avatarUrl],
      );
      
      setState(() => _isLoading = false);
      
      if (profile != null) {
        if (mounted) context.go('/discover');
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to save profile')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Painter
          Positioned.fill(
            child: CustomPaint(
              painter: SignupBackgroundPainter(),
            ),
          ),

          // Content Wrapper
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                        onPressed: () {
                          if (_currentPage > 0) {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          } else {
                            context.pop();
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Only 3 steps to meet the heartbeat',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                // Step Pages
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: (page) => setState(() => _currentPage = page),
                    children: [
                      _buildAccountStep(),
                      _buildGenderAgeStep(),
                      _buildLocationStep(),
                      _buildAvatarStep(),
                    ],
                  ),
                ),

                // Fixed Continue Button at bottom
                Padding(
                  padding: const EdgeInsets.only(left: 24.0, right: 24.0, bottom: 32.0),
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Container(
                        height: 56,
                        alignment: Alignment.center,
                        child: _isLoading 
                            ? const CircularProgressIndicator(strokeWidth: 2, color: Colors.white)
                            : Text(
                                _currentPage == 3 ? 'Complete Sign Up' : 'Continue',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Location Modal Overlay
          if (_showLocationModal)
            _buildLocationModal(),
        ],
      ),
    );
  }

  // STEP 1: Account
  Widget _buildAccountStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Account',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 32),
          _buildCapsuleInput(controller: _nicknameController, label: 'Nickname'),
          const SizedBox(height: 24),
          _buildCapsuleInput(controller: _emailController, label: 'Email', keyboardType: TextInputType.emailAddress),
          const SizedBox(height: 24),
          _buildCapsuleInput(controller: _passwordController, label: 'Password', obscureText: true),
        ],
      ),
    );
  }

  Widget _buildCapsuleInput({
    required TextEditingController controller,
    required String label,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white24),
          ),
          padding: const EdgeInsets.only(top: 14, bottom: 6),
          child: TextField(
            controller: controller,
            obscureText: obscureText,
            keyboardType: keyboardType,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16),
            ),
          ),
        ),
        Positioned(
          top: -12,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                )
              ]
            ),
            child: Text(
              label,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
            ),
          ),
        ),
      ],
    );
  }

  // STEP 2: Gender & Age
  Widget _buildGenderAgeStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My Gender',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Row(
            children: ['Man', 'Woman', 'Couple'].map((g) {
              final isSelected = _gender == g;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ElevatedButton(
                    onPressed: () => setState(() => _gender = g),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSelected ? AppColors.primary : Colors.white,
                      foregroundColor: isSelected ? Colors.white : Colors.black87,
                      minimumSize: const Size(0, 48),
                      elevation: isSelected ? 4 : 0,
                    ),
                    child: Text(
                      g,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 48),
          const Text(
            'My Age',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 48),
          Stack(
            clipBehavior: Clip.none,
            children: [
              SliderTheme(
                data: SliderThemeData(
                  trackHeight: 4,
                  activeTrackColor: Colors.white,
                  inactiveTrackColor: Colors.white30,
                  thumbColor: Colors.white,
                  overlayColor: Colors.white.withValues(alpha: 0.2),
                  valueIndicatorColor: AppColors.primary,
                  showValueIndicator: ShowValueIndicator.never,
                ),
                child: Slider(
                  value: _age,
                  min: 18,
                  max: 80,
                  onChanged: (val) => setState(() => _age = val),
                ),
              ),
              Positioned(
                top: -32,
                left: ((_age - 18) / (80 - 18)) * 300 + 12,
                child: Text(
                  _age.toInt().toString(),
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // STEP 3: Location
  Widget _buildLocationStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Location',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 32),
          _buildDropdownContainer(label: 'Country', value: _country),
          const SizedBox(height: 24),
          _buildDropdownContainer(label: 'State', value: _state),
          const SizedBox(height: 24),
          _buildDropdownContainer(label: 'City', value: _city),
        ],
      ),
    );
  }

  Widget _buildDropdownContainer({required String label, required String value}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white24),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const Icon(Icons.keyboard_arrow_down, color: Colors.white70),
            ],
          ),
        ),
        Positioned(
          top: -12,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11),
            ),
          ),
        ),
      ],
    );
  }

  // STEP 4: Avatar
  Widget _buildAvatarStep() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Show your best to others',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const SizedBox(height: 48),
          Center(
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              child: const Icon(
                Icons.camera_alt_outlined,
                color: Colors.white70,
                size: 48,
              ),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(180, 48),
            ),
            child: const Text('Upload Avatar'),
          ),
        ],
      ),
    );
  }

  // Location Modal UI
  Widget _buildLocationModal() {
    return Positioned.fill(
      child: Container(
        color: Colors.black54,
        alignment: Alignment.bottomCenter,
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xFF1E1E1E),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white10),
                ),
                child: const Icon(Icons.location_on, color: Colors.white),
              ),
              const SizedBox(height: 20),
              const Text(
                'Allow 3way to access this device\'s location?',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _LocationTypeSelector(
                    label: 'Precise',
                    selected: true,
                    icon: Icons.my_location,
                  ),
                  const SizedBox(width: 24),
                  _LocationTypeSelector(
                    label: 'Approximate',
                    selected: false,
                    icon: Icons.location_city,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Divider(color: Colors.white10, height: 1),
              const SizedBox(height: 8),
              _buildModalButton('While using the app'),
              _buildModalButton('Only this time'),
              _buildModalButton('Don\'t allow', isDanger: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModalButton(String text, {bool isDanger = false}) {
    return SizedBox(
      width: double.infinity,
      child: TextButton(
        onPressed: () => setState(() => _showLocationModal = false),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isDanger ? Colors.red : Colors.blue,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _LocationTypeSelector extends StatelessWidget {
  final String label;
  final bool selected;
  final IconData icon;

  const _LocationTypeSelector({
    required this.label,
    required this.selected,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? AppColors.primary : Colors.white12,
              width: selected ? 3 : 1,
            ),
            color: Colors.grey.shade900,
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            color: selected ? AppColors.primary : Colors.white24,
            size: 36,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white54,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

// Geometric diagonal shapes background
class SignupBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 1. Solid dark blue base
    final paintBase = Paint()..color = const Color(0xFF2D5F8B);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paintBase);

    // 2. Light blue diagonal top
    final paintLightBlue = Paint()..color = const Color(0xFF8FB8D3);
    final pathLightBlue = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.22)
      ..lineTo(0, size.height * 0.32)
      ..close();
    canvas.drawPath(pathLightBlue, paintLightBlue);

    // 3. Pink/Red diagonal overlay
    final paintRed = Paint()..color = const Color(0xFFDE5C6A);
    final pathRed = Path()
      ..moveTo(size.width * 0.15, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height * 0.44)
      ..lineTo(0, size.height * 0.58)
      ..lineTo(0, size.height * 0.15)
      ..close();
    canvas.drawPath(pathRed, paintRed);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
