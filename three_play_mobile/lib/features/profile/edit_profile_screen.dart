import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import 'profile_service.dart';
import 'profile_screen.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _bioController = TextEditingController();
  final _displayNameController = TextEditingController();
  final _locationController = TextEditingController();

  List<String> _photos = [];
  List<String> _interests = [];
  Map<String, dynamic> _basics = {};
  Map<String, dynamic>? _spotifyAnthem;

  final List<String> _presetInterests = [
    'Hiking', 'Cooking', 'Coffee', 'Yoga', 'Travel', 'Photography',
    'Gaming', 'Wine Tasting', 'Music', 'Art', 'Skating', 'Fitness',
    'Polyamory', 'Vinyl', 'Reading', 'Gardening', 'Festivals', 'EDM'
  ];

  final List<String> _demoAvatars = [
    'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1589156280159-27698a70f29e?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1614283233556-f35b0c801ef1?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1492562080023-ab3db95bfbce?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=500&auto=format&fit=crop',
    'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=500&auto=format&fit=crop',
  ];

  final List<Map<String, String>> _popularSongs = [
    {'title': 'Espresso', 'artist': 'Sabrina Carpenter', 'albumArt': 'https://i.scdn.co/image/ab67616d0000b273f05e6b1d428bf9f143cb8d2a'},
    {'title': 'Not Like Us', 'artist': 'Kendrick Lamar', 'albumArt': 'https://i.scdn.co/image/ab67616d0000b2731c6a2e482ad0d1dfc6a3cf20'},
    {'title': 'Starboy', 'artist': 'The Weeknd', 'albumArt': 'https://i.scdn.co/image/ab67616d0000b2734718dec7054f58bc4550181b'},
    {'title': 'Cruel Summer', 'artist': 'Taylor Swift', 'albumArt': 'https://i.scdn.co/image/ab67616d0000b273e787cffec20aa3a396275557'},
    {'title': 'Flowers', 'artist': 'Miley Cyrus', 'albumArt': 'https://i.scdn.co/image/ab67616d0000b273f05e6b1d428bf9f143cb8d2a'},
    {'title': 'Dreams', 'artist': 'Fleetwood Mac', 'albumArt': 'https://i.scdn.co/image/ab67616d0000b273cbe54019f35ba49589b1d566'},
  ];

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadProfileData();
    });
  }

  void _loadProfileData() async {
    final profile = ref.read(myProfileProvider).value;
    if (profile != null) {
      setState(() {
        _displayNameController.text = profile.displayName;
        _bioController.text = profile.bio ?? '';
        _locationController.text = profile.location ?? '';
        _photos = List<String>.from(profile.photos ?? []);
        _interests = List<String>.from(profile.interests);
        _basics = Map<String, dynamic>.from(profile.basics);
        _spotifyAnthem = profile.spotifyAnthem;
      });
    }
  }

  @override
  void dispose() {
    _bioController.dispose();
    _displayNameController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(int index) async {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              const ListTile(
                title: Text('Add Photo or Loop Video',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: AppColors.primary),
                title: const Text('Pick from Gallery', style: TextStyle(color: Colors.white)),
                onTap: () async {
                  Navigator.pop(context);
                  final picker = ImagePicker();
                  final image = await picker.pickImage(source: ImageSource.gallery);
                  if (image != null) {
                    _addPhotoUrl(image.path);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt, color: AppColors.primary),
                title: const Text('Take Photo / Video', style: TextStyle(color: Colors.white)),
                onTap: () async {
                  Navigator.pop(context);
                  final picker = ImagePicker();
                  final image = await picker.pickImage(source: ImageSource.camera);
                  if (image != null) {
                    _addPhotoUrl(image.path);
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.face, color: AppColors.primary),
                title: const Text('Use AI Demo Portrait', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showPresetPicker();
                },
              ),
              ListTile(
                leading: const Icon(Icons.link, color: AppColors.primary),
                title: const Text('Enter Custom Image/Loop URL', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showUrlInputDialog();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _addPhotoUrl(String url) {
    setState(() {
      if (_photos.length < 9) {
        _photos.add(url);
      }
    });
  }

  void _removePhoto(int index) {
    setState(() {
      _photos.removeAt(index);
    });
  }

  void _showPresetPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      builder: (context) {
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: _demoAvatars.length,
          itemBuilder: (context, idx) {
            return GestureDetector(
              onTap: () {
                _addPhotoUrl(_demoAvatars[idx]);
                Navigator.pop(context);
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(_demoAvatars[idx], fit: BoxFit.cover),
              ),
            );
          },
        );
      },
    );
  }

  void _showUrlInputDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text('Enter URL', style: TextStyle(color: Colors.white)),
          content: TextField(
            controller: controller,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'https://example.com/image.jpg',
              hintStyle: TextStyle(color: Colors.white38),
              enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  _addPhotoUrl(controller.text);
                }
                Navigator.pop(context);
              },
              child: const Text('Add', style: TextStyle(color: AppColors.primary)),
            ),
          ],
        );
      },
    );
  }

  void _showSpotifyPicker() {
    final searchController = TextEditingController();
    List<Map<String, String>> filteredSongs = List.from(_popularSongs);

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                top: 20,
                left: 16,
                right: 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Select Spotify Anthem',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 12),
                  TextField(
                    controller: searchController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Search songs or artists...',
                      hintStyle: const TextStyle(color: Colors.white38),
                      prefixIcon: const Icon(Icons.search, color: Colors.white54),
                      filled: true,
                      fillColor: AppColors.surfaceLight,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (val) {
                      setModalState(() {
                        if (val.isEmpty) {
                          filteredSongs = List.from(_popularSongs);
                        } else {
                          filteredSongs = _popularSongs
                              .where((s) =>
                                  s['title']!.toLowerCase().contains(val.toLowerCase()) ||
                                  s['artist']!.toLowerCase().contains(val.toLowerCase()))
                              .toList();
                          if (filteredSongs.isEmpty) {
                            filteredSongs = [
                              {'title': val, 'artist': 'Custom Artist', 'albumArt': 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=100&auto=format&fit=crop'}
                            ];
                          }
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text('Popular Anthems',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white70)),
                  const SizedBox(height: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 250),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: filteredSongs.length,
                      itemBuilder: (context, idx) {
                        final song = filteredSongs[idx];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.network(song['albumArt']!, width: 44, height: 44, fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(color: AppColors.surfaceLight, child: const Icon(Icons.music_note, color: Colors.white)),
                            ),
                          ),
                          title: Text(song['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          subtitle: Text(song['artist']!, style: const TextStyle(color: Colors.white54)),
                          onTap: () {
                            setState(() {
                              _spotifyAnthem = {
                                'title': song['title'],
                                'artist': song['artist'],
                                'albumArt': song['albumArt'],
                              };
                            });
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    final updated = await ref.read(profileServiceProvider).updateProfile(
          displayName: _displayNameController.text,
          bio: _bioController.text,
          location: _locationController.text,
          photos: _photos,
          interests: _interests,
          basics: _basics,
          spotifyAnthem: _spotifyAnthem,
        );

    setState(() => _isSaving = false);

    if (updated != null) {
      // Refresh provider
      ref.invalidate(myProfileProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully!')),
        );
        context.pop();
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to update profile.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        actions: [
          _isSaving
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)),
                  ),
                )
              : TextButton(
                  onPressed: _saveProfile,
                  child: const Text('Save', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Photos Grid
              const Text('Photos & Loops', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 4),
              const Text('Add up to 9 photos or 2-second loops. Tap to add or long-press to remove.', style: TextStyle(fontSize: 12, color: Colors.white54)),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.8,
                ),
                itemCount: 9,
                itemBuilder: (context, idx) {
                  final hasPhoto = idx < _photos.length;
                  final url = hasPhoto ? _photos[idx] : null;

                  return GestureDetector(
                    onTap: () => hasPhoto ? null : _pickPhoto(idx),
                    onLongPress: () => hasPhoto ? _removePhoto(idx) : null,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.surfaceLight, width: 2),
                      ),
                      child: Stack(
                        children: [
                          if (url != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: url.startsWith('http')
                                  ? Image.network(url, width: double.infinity, height: double.infinity, fit: BoxFit.cover,
                                      errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.error, color: Colors.red)),
                                    )
                                  : Image.file(File(url), width: double.infinity, height: double.infinity, fit: BoxFit.cover),
                            ),
                          if (url == null)
                            const Center(child: Icon(Icons.add_a_photo_outlined, color: Colors.white54, size: 28)),
                          if (url != null)
                            Positioned(
                              top: 4,
                              right: 4,
                              child: GestureDetector(
                                onTap: () => _removePhoto(idx),
                                child: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                                  child: const Icon(Icons.close, size: 14, color: Colors.white),
                                ),
                              ),
                            ),
                          Positioned(
                            bottom: 4,
                            left: 4,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(4)),
                              child: Text('${idx + 1}', style: const TextStyle(fontSize: 10, color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),

              // Basic Fields
              TextFormField(
                controller: _displayNameController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Display Name',
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.surfaceLight)),
                ),
                validator: (val) => val == null || val.isEmpty ? 'Display name is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Location',
                  labelStyle: TextStyle(color: Colors.white70),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.surfaceLight)),
                ),
              ),
              const SizedBox(height: 16),

              // Bio
              const Text('Bio', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _bioController,
                maxLines: 4,
                maxLength: 500,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Write a short, engaging description about who you are...",
                  hintStyle: const TextStyle(color: Colors.white38),
                  filled: true,
                  fillColor: AppColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Interests
              const Text('Interests & Passions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _presetInterests.map((interest) {
                  final isSelected = _interests.contains(interest);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (isSelected) {
                          _interests.remove(interest);
                        } else {
                          _interests.add(interest);
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isSelected ? AppColors.primary : AppColors.surfaceLight),
                      ),
                      child: Text(
                        interest,
                        style: TextStyle(color: isSelected ? Colors.white : Colors.white70, fontSize: 13),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Basics & Lifestyle
              const Text('Basics & Lifestyle', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 12),
              _buildDropdown('Relationship Goals', 'relationshipGoals', [
                'Long-term connection',
                'Short-term fun',
                'Polyamorous connection',
                'Open relationship',
                'Just chatting'
              ]),
              _buildTextField('Job Title', 'job'),
              _buildTextField('Education', 'education'),
              _buildDropdown('Star Sign', 'starSign', [
                'Aries', 'Taurus', 'Gemini', 'Cancer', 'Leo', 'Virgo',
                'Libra', 'Scorpio', 'Sagittarius', 'Capricorn', 'Aquarius', 'Pisces'
              ]),
              _buildDropdown('Pets', 'pets', ['Dog person', 'Cat person', 'Both', 'None', 'Other']),
              _buildDropdown('Smoking', 'smoking', ['Non-smoker', 'Smoker', 'Social smoker']),

              const SizedBox(height: 24),

              // Spotify Anthem
              const Text('Spotify Anthem', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 8),
              if (_spotifyAnthem == null)
                GestureDetector(
                  onTap: _showSpotifyPicker,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.surfaceLight),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.music_note, color: Colors.green),
                        SizedBox(width: 8),
                        Text('Link your favorite song', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.surfaceLight),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(_spotifyAnthem!['albumArt'] ?? '', width: 56, height: 56, fit: BoxFit.cover),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_spotifyAnthem!['title'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
                            const SizedBox(height: 2),
                            Text(_spotifyAnthem!['artist'] ?? '', style: const TextStyle(color: Colors.white54)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white54),
                        onPressed: () {
                          setState(() {
                            _spotifyAnthem = null;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, String key, List<String> options) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        value: _basics[key] as String?,
        dropdownColor: AppColors.surface,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.surfaceLight)),
        ),
        items: options.map((opt) {
          return DropdownMenuItem(value: opt, child: Text(opt));
        }).toList(),
        onChanged: (val) {
          setState(() {
            _basics[key] = val;
          });
        },
      ),
    );
  }

  Widget _buildTextField(String label, String key) {
    final controller = TextEditingController(text: _basics[key] as String? ?? '');
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.surfaceLight)),
        ),
        onChanged: (val) {
          _basics[key] = val;
        },
      ),
    );
  }
}
