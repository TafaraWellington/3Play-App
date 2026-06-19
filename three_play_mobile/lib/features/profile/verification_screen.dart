import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import 'profile_service.dart';
import 'profile_screen.dart';

class VerificationScreen extends ConsumerStatefulWidget {
  const VerificationScreen({super.key});

  @override
  ConsumerState<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends ConsumerState<VerificationScreen> {
  int _step = 0; // 0: Intro, 1: Scan, 2: Success
  double _scanProgress = 0.0;
  String _scanInstruction = 'Position your face inside the circle';
  Timer? _scanTimer;
  double _scannerY = 0.0;
  bool _scanningUp = false;
  Timer? _animationTimer;

  void _startScanning() {
    setState(() {
      _step = 1;
      _scanProgress = 0.0;
      _scanInstruction = 'Position your face inside the circle';
    });

    // Animate scanner bar up and down
    _animationTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (!mounted) return;
      setState(() {
        if (_scanningUp) {
          _scannerY -= 0.05;
          if (_scannerY <= 0.0) _scanningUp = false;
        } else {
          _scannerY += 0.05;
          if (_scannerY >= 1.0) _scanningUp = true;
        }
      });
    });

    // Update progress and instructions
    _scanTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      if (!mounted) return;
      setState(() {
        _scanProgress += 0.02;

        if (_scanProgress >= 1.0) {
          _scanProgress = 1.0;
          _scanTimer?.cancel();
          _animationTimer?.cancel();
          _completeVerification();
        } else if (_scanProgress > 0.7) {
          _scanInstruction = 'Hold still, completing scan...';
        } else if (_scanProgress > 0.4) {
          _scanInstruction = 'Now, please smile gently...';
        } else if (_scanProgress > 0.15) {
          _scanInstruction = 'Please look directly at the screen';
        }
      });
    });
  }

  void _completeVerification() async {
    final profile = ref.read(myProfileProvider).value;
    if (profile != null) {
      await ref.read(profileServiceProvider).updateProfile(
            displayName: profile.displayName,
            isVerified: true,
          );
      ref.invalidate(myProfileProvider);
    }
    setState(() {
      _step = 2;
    });
  }

  @override
  void dispose() {
    _scanTimer?.cancel();
    _animationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Photo Verification'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _buildBody(),
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_step) {
      case 0:
        return _buildIntroStep();
      case 1:
        return _buildScanStep();
      case 2:
        return _buildSuccessStep();
      default:
        return _buildIntroStep();
    }
  }

  Widget _buildIntroStep() {
    return Column(
      key: const ValueKey('intro'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        // Blue Checkmark Badge
        Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
            ),
            const Icon(
              Icons.verified,
              size: 80,
              color: Colors.blue,
            ),
          ],
        ),
        const SizedBox(height: 32),
        const Text(
          'Get Photo Verified',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 16),
        const Text(
          'Get the blue checkmark by completing the selfie verification process. This confirms you look like your photos and builds trust with matches.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.white70, height: 1.4),
        ),
        const Spacer(),
        ElevatedButton(
          onPressed: _startScanning,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 54),
          ),
          child: const Text('Start Selfie Verification', style: TextStyle(fontSize: 16)),
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () => context.pop(),
          child: const Text('Maybe Later', style: TextStyle(color: Colors.white54)),
        ),
      ],
    );
  }

  Widget _buildScanStep() {
    return Column(
      key: const ValueKey('scan'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        // Selfie frame container
        Text(
          _scanInstruction,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 24),
        Center(
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Circular progress
              SizedBox(
                width: 280,
                height: 280,
                child: CircularProgressIndicator(
                  value: _scanProgress,
                  strokeWidth: 6,
                  color: AppColors.primary,
                  backgroundColor: AppColors.surface,
                ),
              ),
              // Inside selfie preview simulator
              Container(
                width: 260,
                height: 260,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface,
                ),
                child: ClipOval(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Mock Camera Image/silhouette
                      Icon(
                        Icons.face_retouching_natural,
                        size: 140,
                        color: Colors.white.withValues(alpha: 0.15),
                      ),
                      // Scanner overlay line
                      Positioned(
                        top: 260 * _scannerY,
                        left: 0,
                        right: 0,
                        child: Container(
                          height: 4,
                          decoration: BoxDecoration(
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.8),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Text(
          '${(_scanProgress * 100).toInt()}% completed',
          style: const TextStyle(color: Colors.white54, fontSize: 16),
        ),
        const Spacer(),
        TextButton(
          onPressed: () {
            _scanTimer?.cancel();
            _animationTimer?.cancel();
            setState(() => _step = 0);
          },
          child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
        ),
      ],
    );
  }

  Widget _buildSuccessStep() {
    return Column(
      key: const ValueKey('success'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(),
        // Verified animation mock
        const Icon(
          Icons.check_circle_outline,
          size: 100,
          color: Colors.green,
        ),
        const SizedBox(height: 32),
        const Text(
          'Verification Successful!',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 16),
        const Text(
          'Your identity has been confirmed and the blue checkmark badge has been added to your profile.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.white70, height: 1.4),
        ),
        const Spacer(),
        ElevatedButton(
          onPressed: () => context.pop(),
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 54),
          ),
          child: const Text('Back to Profile', style: TextStyle(fontSize: 16)),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
